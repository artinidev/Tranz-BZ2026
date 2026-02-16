import React from 'react';

interface DividerWidgetProps {
    line?: boolean;
    height?: number;
    [key: string]: any;
}

export default function DividerWidget({ line = true, height = 20, ...props }: DividerWidgetProps) {
    return (
        <div style={{ padding: `${height / 2}px 0` }} {...props}>
            {line && <hr style={{ border: 'none', borderTop: '1px solid #ccc', margin: 0 }} />}
        </div>
    );
}
