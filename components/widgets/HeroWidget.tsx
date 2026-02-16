import React from 'react';

interface HeroWidgetProps {
    title?: string;
    subtitle?: string;
    buttonText?: string;
    align?: 'left' | 'center' | 'right';
    backgroundColor?: string;
    textColor?: string;
    [key: string]: any;
}

export default function HeroWidget({
    title = 'Welcome',
    subtitle = 'We offer the full spectrum of services to help.',
    buttonText = 'Learn More',
    align = 'left',
    backgroundColor = '#ffffff',
    textColor = '#000000',
    ...props
}: HeroWidgetProps) {
    return (
        <div style={{
            padding: '40px 20px',
            backgroundColor: backgroundColor,
            color: textColor,
            textAlign: align,
            display: 'flex',
            flexDirection: 'column',
            gap: '16px',
            alignItems: align === 'center' ? 'center' : align === 'right' ? 'flex-end' : 'flex-start'
        }} {...props}>
            <h1 style={{ margin: 0, fontSize: '2.5rem', fontWeight: 700, lineHeight: 1.2 }}>{title}</h1>
            <p style={{ margin: 0, fontSize: '1.1rem', opacity: 0.8, maxWidth: '600px' }}>{subtitle}</p>
            {buttonText && (
                <button style={{
                    marginTop: '16px',
                    padding: '12px 24px',
                    backgroundColor: 'var(--primary)',
                    color: '#fff',
                    border: 'none',
                    borderRadius: '4px',
                    fontSize: '1rem',
                    fontWeight: 600,
                    cursor: 'pointer'
                }}>
                    {buttonText}
                </button>
            )}
        </div>
    );
}
