use anyhow::Result;
use sdl2::{
    render::{Canvas, Texture},
    video::Window,
};

pub fn render(
    canvas: &mut Canvas<Window>,
    texture: &mut Texture,
    framebuffer: &[u8],
) -> Result<()> {
    texture
        .with_lock(None, |buffer: &mut [u8], pitch: usize| {
            for y in 0..144 {
                for x in 0..180 {
                    let pixel = framebuffer[y * 180 + x];
                    let offset = y * pitch + x;

                    buffer[offset] = pixel;
                }
            }
        })
        .unwrap();

    canvas.clear();
    canvas.copy(&texture, None, None).unwrap();
    canvas.present();

    Ok(())
}
