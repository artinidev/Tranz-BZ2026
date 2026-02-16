import { WidgetItem } from '@/app/page';
import { ThemeSettings } from '@/components/ThemeSettingsPanel';

export function generateHTML(widgets: WidgetItem[], theme?: ThemeSettings): string {
  const primaryColor = theme?.primaryColor || '#10b981';
  const backgroundColor = theme?.backgroundColor || '#ffffff';
  const fontFamily = theme?.fontFamily || 'Inter, sans-serif';

  const styles = `
    body { margin: 0; padding: 0; font-family: ${fontFamily}; background-color: #f4f4f4; }
    .container { max-width: 600px; margin: 0 auto; background-color: ${backgroundColor}; }
    .widget { width: 100%; }
    img { max-width: 100%; height: auto; display: block; }
    a { text-decoration: none; }
  `;

  const renderWidget = (widget: WidgetItem) => {
    const { type, props } = widget;
    const style = props?.style || {};
    const styleString = Object.entries(style).map(([k, v]) => `${k.replace(/[A-Z]/g, m => `-${m.toLowerCase()}`)}:${v}`).join(';');

    switch (type) {
      case 'text':
        return `<div style="padding: 10px; ${styleString}">${props?.content || ''}</div>`;

      case 'image':
        return `
          <div style="padding: 10px; text-align: center; ${styleString}">
            ${props?.src ? `<img src="${props.src}" alt="${props.alt || ''}" style="max-width: 100%; border-radius: 8px;" />` : '<div style="background:#eee; padding: 20px;">Image Placeholder</div>'}
          </div>`;

      case 'button':
        return `
          <div style="padding: 10px; text-align: center; ${styleString}">
            <a href="${props?.url || '#'}" style="display: inline-block; background-color: ${props?.color || '#000'}; color: ${props?.textColor || '#fff'}; padding: 10px 20px; border-radius: 4px; text-decoration: none; font-weight: 500;">
              ${props?.label || 'Button'}
            </a>
          </div>`;

      case 'divider':
        return `
          <div style="padding: ${(props?.height || 20) / 2}px 0; ${styleString}">
            ${props?.line ? '<hr style="border: none; border-top: 1px solid #ccc; margin: 0;" />' : ''}
          </div>`;

      case 'hero':
        return `
          <div style="padding: 40px 20px; background-color: ${props?.backgroundColor || '#ffffff'}; color: ${props?.textColor || '#000000'}; text-align: ${props?.align || 'left'}; ${styleString}">
            <h1 style="margin: 0; font-size: 2.5rem; font-weight: 700; line-height: 1.2;">${props?.title || 'Welcome'}</h1>
            <p style="margin: 16px 0 0; font-size: 1.1rem; opacity: 0.8;">${props?.subtitle || ''}</p>
            ${props?.buttonText ? `
              <div style="margin-top: 24px;">
                <a href="#" style="display: inline-block; background-color: #10b981; color: #fff; padding: 12px 24px; border-radius: 4px; text-decoration: none; font-weight: 600;">${props.buttonText}</a>
              </div>` : ''}
          </div>`;

      case 'feature':
        const isRight = props?.imagePosition === 'right';
        return `
          <div style="padding: 40px 20px; background-color: #ffffff; ${styleString}">
            <table width="100%" cellpadding="0" cellspacing="0">
              <tr>
                ${isRight ? `
                  <td width="50%" style="padding-right: 20px; vertical-align: middle;">
                    <h2 style="margin: 0; font-size: 2rem; font-weight: 700;">${props?.title || 'About Us'}</h2>
                    <p style="margin: 16px 0; font-size: 1rem; line-height: 1.6; color: #666;">${props?.text || ''}</p>
                    <a href="#" style="color: #10b981; font-weight: 600; text-decoration: none;">Read More &rarr;</a>
                  </td>
                  <td width="50%" style="vertical-align: middle;">
                    <div style="width: 100%; height: 300px; background-color: #f0f0f0; border-radius: 8px; display: flex; align-items: center; justify-content: center;">
                      ${props?.imageSrc ? `<img src="${props.imageSrc}" style="max-width: 100%; max-height: 100%;" />` : '<span style="color: #888;">Image Placeholder</span>'}
                    </div>
                  </td>
                ` : `
                  <td width="50%" style="padding-right: 20px; vertical-align: middle;">
                    <div style="width: 100%; height: 300px; background-color: #f0f0f0; border-radius: 8px; display: flex; align-items: center; justify-content: center;">
                      ${props?.imageSrc ? `<img src="${props.imageSrc}" style="max-width: 100%; max-height: 100%;" />` : '<span style="color: #888;">Image Placeholder</span>'}
                    </div>
                  </td>
                  <td width="50%" style="vertical-align: middle;">
                    <h2 style="margin: 0; font-size: 2rem; font-weight: 700;">${props?.title || 'About Us'}</h2>
                    <p style="margin: 16px 0; font-size: 1rem; line-height: 1.6; color: #666;">${props?.text || ''}</p>
                    <a href="#" style="color: #10b981; font-weight: 600; text-decoration: none;">Read More &rarr;</a>
                  </td>
                `}
              </tr>
            </table>
          </div>`;

      case 'grid':
        const cols = props?.columns || 3;
        const width = 100 / cols;
        return `
          <div style="padding: 40px 20px; background-color: #ffffff; ${styleString}">
            ${props?.title ? `<h2 style="text-align: center; margin-bottom: 40px; font-size: 2rem; font-weight: 700;">${props.title}</h2>` : ''}
            <table width="100%" cellpadding="0" cellspacing="0">
              <tr>
                ${(props?.items || []).map((item: any, i: number) => `
                  <td width="${width}%" style="padding: 0 10px; text-align: center; vertical-align: top;">
                    <div style="width: 64px; height: 64px; margin: 0 auto 12px; border-radius: 50%; background-color: #f5f5f5; line-height: 64px; font-size: 1.2rem; font-weight: 700; color: #10b981;">
                      ${i + 1}
                    </div>
                    <h3 style="margin: 0 0 8px; font-size: 1.2rem; font-weight: 600;">${item.title}</h3>
                    <p style="margin: 0; font-size: 0.9rem; color: #666; line-height: 1.5;">${item.description}</p>
                  </td>
                `).join('')}
              </tr>
            </table>
          </div>`;

      default:
        return '';
    }
  };

  return `
<!DOCTYPE html>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Newsletter</title>
  <style>${styles}</style>
</head>
<body>
  <div class="container">
    ${widgets.map(renderWidget).join('')}
  </div>
</body>
</html>`;
}
