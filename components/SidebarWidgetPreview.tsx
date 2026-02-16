import React from 'react';
import TextWidget from './widgets/TextWidget';
import ImageWidget from './widgets/ImageWidget';
import ButtonWidget from './widgets/ButtonWidget';
import DividerWidget from './widgets/DividerWidget';
import HeroWidget from './widgets/HeroWidget';
import FeatureWidget from './widgets/FeatureWidget';
import GridWidget from './widgets/GridWidget';

interface SidebarWidgetPreviewProps {
    type: string;
    initialProps?: Record<string, any>;
}

export default function SidebarWidgetPreview({ type, initialProps }: SidebarWidgetPreviewProps) {
    const style: React.CSSProperties = {
        pointerEvents: 'none', // Disable interaction
        transform: 'scale(0.8)', // Scale down slightly
        transformOrigin: 'top left',
        width: '125%', // Compensate for scale (1 / 0.8)
        marginBottom: '-20%', // Compensate for scale height
        border: '1px solid var(--border)',
        borderRadius: '4px',
        overflow: 'hidden',
        background: 'white',
    };

    const renderPreview = () => {
        switch (type) {
            case 'text':
                return <TextWidget content={initialProps?.content} {...initialProps} />;
            case 'image':
                return <ImageWidget {...initialProps} />;
            case 'button':
                return <ButtonWidget {...initialProps} />;
            case 'divider':
                return <DividerWidget {...initialProps} />;
            case 'hero':
                return <HeroWidget {...initialProps} />;
            case 'feature':
                return <FeatureWidget {...initialProps} />;
            case 'grid':
                return <GridWidget {...initialProps} />;
            default:
                return <div>Unknown</div>;
        }
    };

    return (
        <div style={{
            padding: '8px',
            background: 'var(--background-secondary)',
            borderRadius: '6px',
            cursor: 'grab',
            overflow: 'hidden'
        }}>
            <div style={style}>
                {renderPreview()}
            </div>
        </div>
    );
}
