import React from 'react';

interface ImageWidgetProps {
    style?: React.CSSProperties;
    [key: string]: any;
}

export default function ImageWidget({ style, ...props }: ImageWidgetProps) {
    return (
        <div style={{ padding: '10px', textAlign: 'center' }} {...props}>
            <div style={{
                backgroundColor: '#f0f0f0',
                height: '200px',
                display: 'flex',
                alignItems: 'center',
                justifyContent: 'center',
                color: '#888',
                border: '2px dashed #ccc',
                borderRadius: '4px',
                ...style
            }}>
                <span>Image Placeholder</span>
            </div>
        </div>
    );
}
