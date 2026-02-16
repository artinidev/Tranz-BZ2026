import React from 'react';

interface FeatureWidgetProps {
    title?: string;
    text?: string;
    imageSrc?: string;
    imagePosition?: 'left' | 'right';
    [key: string]: any;
}

export default function FeatureWidget({
    title = 'About Us',
    text = 'We offer the full spectrum of services to help you grow your business and achieve your goals.',
    imageSrc,
    imagePosition = 'left',
    ...props
}: FeatureWidgetProps) {
    const flexDirection = imagePosition === 'right' ? 'row-reverse' : 'row';

    return (
        <div style={{
            display: 'flex',
            flexDirection: flexDirection,
            alignItems: 'center',
            gap: '40px',
            padding: '40px 20px',
            backgroundColor: '#fff',
            flexWrap: 'wrap' // Responsive wrapping
        }} {...props}>
            {/* Image Side */}
            <div style={{ flex: 1, minWidth: '300px' }}>
                <div style={{
                    width: '100%',
                    height: '300px',
                    backgroundColor: '#f0f0f0',
                    backgroundImage: imageSrc ? `url(${imageSrc})` : undefined,
                    backgroundSize: 'cover',
                    backgroundPosition: 'center',
                    borderRadius: '8px',
                    display: 'flex',
                    alignItems: 'center',
                    justifyContent: 'center',
                    color: '#888'
                }}>
                    {!imageSrc && <span>Image Placeholder</span>}
                </div>
            </div>

            {/* Text Side */}
            <div style={{ flex: 1, minWidth: '300px', display: 'flex', flexDirection: 'column', gap: '16px' }}>
                <h2 style={{ margin: 0, fontSize: '2rem', fontWeight: 700 }}>{title}</h2>
                <p style={{ margin: 0, fontSize: '1rem', lineHeight: 1.6, color: 'var(--text-secondary)' }}>{text}</p>
                <a href="#" style={{ color: 'var(--primary)', fontWeight: 600, textDecoration: 'none' }}>Read More &rarr;</a>
            </div>
        </div>
    );
}
