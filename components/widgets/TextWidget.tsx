import React from 'react';

interface TextWidgetProps {
    content?: string;
    readOnly?: boolean;
    [key: string]: any;
}

export default function TextWidget({ content, readOnly, ...props }: TextWidgetProps) {
    return (
        <div
            style={{ padding: '10px', outline: 'none', cursor: readOnly ? 'default' : 'text' }}
            contentEditable={!readOnly}
            suppressContentEditableWarning
            dangerouslySetInnerHTML={{ __html: content || 'Start writing...' }}
            {...props}
        />
    );
}
