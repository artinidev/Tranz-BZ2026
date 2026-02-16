import React from 'react';

interface ButtonWidgetProps {
    label?: string;
    color?: string;
    textColor?: string;
    style?: React.CSSProperties;
    [key: string]: any;
}

export default function ButtonWidget({ label = 'Button', color = '#000', textColor = '#fff', style, ...props }: ButtonWidgetProps) {
    return (
        <div style={{ padding: '10px', textAlign: 'center' }} {...props}>
            <button style={{
                backgroundColor: color,
                color: textColor,
                padding: '10px 20px',
                border: 'none',
                borderRadius: '4px',
                cursor: 'pointer',
                fontWeight: 500,
                ...style,
            }}>
                {label}
            </button>
        </div>
    );
}
