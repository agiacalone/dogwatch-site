//! The website's screens and manual, from the game's own drawing code.
//!
//! Not part of Dog Watch: `scripts/game-dump.sh` in the site's repository
//! copies this file into a scratch clone of the game as a test-only module
//! of the `tui` crate, and adds a `shot NAME WxH` step to the scenario
//! harness (`scenarios.rs`). Each scene in the site's `scripts/scenes/` is
//! played by that harness exactly as a regression scenario is, and each
//! `shot` writes one frame's cells, drawn by `screen::draw` as the game
//! draws them, to `$DW_OUT/NAME.json`. The manual is written out as the
//! game shows it, with the games written in from their own files. The
//! game's own source is never changed.

use super::*;
use ratatui::style::Color;
use std::path::PathBuf;

fn out_dir() -> PathBuf {
    PathBuf::from(std::env::var_os("DW_OUT").expect("DW_OUT names the output folder"))
}

/// A colour as JSON: `"#rrggbb"`, a number for an indexed colour, `null`
/// for the terminal's own, or the colour's name.
fn col(c: Color) -> String {
    match c {
        Color::Rgb(r, g, b) => format!("\"#{r:02x}{g:02x}{b:02x}\""),
        Color::Reset => "null".into(),
        Color::Indexed(i) => format!("{i}"),
        other => esc(&format!("{other:?}")),
    }
}

/// A JSON string.
fn esc(s: &str) -> String {
    let mut o = String::from("\"");
    for ch in s.chars() {
        match ch {
            '"' => o.push_str("\\\""),
            '\\' => o.push_str("\\\\"),
            c if (c as u32) < 0x20 => o.push_str(&format!("\\u{:04x}", c as u32)),
            c => o.push(c),
        }
    }
    o.push('"');
    o
}

/// One frame, `w` by `h`, as JSON: the theme's ground and ink (for a cell
/// left in the terminal's own colours), then each row as cells of
/// `[symbol, fg, bg, modifier bits]`.
pub(crate) fn shot(app: &App, name: &str, w: u16, h: u16) {
    let mut term = ratatui::Terminal::new(ratatui::backend::TestBackend::new(w, h)).unwrap();
    term.draw(|f| screen::draw(f, app)).unwrap();
    let buf = term.backend().buffer().clone();
    let t = theme();
    let mut j = format!(
        "{{\"w\":{w},\"h\":{h},\"bg\":{},\"value\":{},\"rows\":[",
        col(t.bg),
        col(t.value)
    );
    for y in 0..h {
        if y > 0 {
            j.push(',');
        }
        j.push('[');
        for x in 0..w {
            if x > 0 {
                j.push(',');
            }
            let c = &buf[(x, y)];
            j.push_str(&format!(
                "[{},{},{},{}]",
                esc(c.symbol()),
                col(c.fg),
                col(c.bg),
                c.modifier.bits()
            ));
        }
        j.push(']');
    }
    j.push_str("]}\n");
    let out = out_dir();
    std::fs::create_dir_all(&out).unwrap();
    std::fs::write(out.join(format!("{name}.json")), j).unwrap();
}

/// Every scene in `$DW_SCENES`, played; its transcript kept beside its
/// frames. And the manual as the game shows it. Does nothing unless asked.
#[test]
fn site_dump() {
    let Some(scenes) = std::env::var_os("DW_SCENES") else {
        return;
    };
    let out = out_dir();
    std::fs::create_dir_all(&out).unwrap();
    let app = App::new(tests::catalogue(), 1, 1);
    std::fs::write(out.join("manual.md"), app.manual_text()).unwrap();
    let mut files: Vec<PathBuf> = std::fs::read_dir(&scenes)
        .unwrap()
        .map(|e| e.unwrap().path())
        .filter(|p| p.extension().is_some_and(|e| e == "scn"))
        .collect();
    files.sort();
    for f in files {
        let name = f.file_stem().unwrap().to_string_lossy().to_string();
        let src = std::fs::read_to_string(&f).unwrap();
        let said = scenarios::play(&name, &src).unwrap_or_else(|e| panic!("{e}"));
        std::fs::write(out.join(format!("{name}.txt")), said).unwrap();
    }
}
