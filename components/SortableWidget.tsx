import React from 'react';
import { useSortable } from '@dnd-kit/sortable';
import { CSS } from '@dnd-kit/utilities';
import { Trash2, GripVertical } from 'lucide-react';
import TextWidget from './widgets/TextWidget';
import ImageWidget from './widgets/ImageWidget';
import ButtonWidget from './widgets/ButtonWidget';
import DividerWidget from './widgets/DividerWidget';
import HeroWidget from './widgets/HeroWidget';
import FeatureWidget from './widgets/FeatureWidget';
import GridWidget from './widgets/GridWidget';

interface SortableWidgetProps {
    id: string;
    type: string;
    // content?: string; // Removed as per instruction
    onDelete?: (id: string) => void;
    selected?: boolean; // Added as per instruction
    onSelect?: (id: string) => void; // Added as per instruction
    [key: string]: any; // Allow other props
}

export default function SortableWidget({ id, type, selected, onSelect, onDelete, ...props }: SortableWidgetProps) {
    const {
        attributes,
        listeners,
        setNodeRef,
        transform,
        transition,
        isDragging,
    } = useSortable({ id });

    const style = {
        transform: CSS.Transform.toString(transform),
        transition,
        opacity: isDragging ? 0.5 : 1,
        marginBottom: '16px',
        backgroundColor: 'white',
        border: isDragging ? '2px dashed var(--primary)' : '1px solid transparent',
        borderRadius: 'var(--radius-sm)',
        position: 'relative' as const,
    };

    const renderWidget = () => {
        const { style, ...otherProps } = props;
        switch (type) {
            case 'text':
                return <TextWidget {...otherProps} />;
            case 'image':
                return <ImageWidget style={style} {...otherProps} />;
            case 'button':
                return <ButtonWidget style={style} {...otherProps} />;
            case 'divider':
                return <DividerWidget style={style} {...otherProps} />;
            case 'hero':
                return <HeroWidget style={style} {...otherProps} />;
            case 'feature':
                return <FeatureWidget style={style} {...otherProps} />;
            case 'grid':
                return <GridWidget style={style} {...otherProps} />;
            default:
                return <div>Unknown Widget</div>;
        }
    };

    return (
        <div ref={setNodeRef} style={style} className="group">
            {/* Widget Content Area */}
            <div style={{ padding: '20px', minHeight: '60px', border: '1px solid transparent', borderRadius: 'var(--radius-sm)', position: 'relative' }}>
                {renderWidget()}
            </div>

            {/* Hover Controls */}
            <div
                style={{
                    position: 'absolute',
                    top: '-10px',
                    right: '-10px',
                    display: 'none', // Hidden by default, shown on hover via CSS (needs global or module css to handle group-hover properly, doing inline for now with a trick or just always showing handle)
                    gap: '4px',
                }}
                className="group-hover-controls" // We'll add a global style for this
            >
                {/* Actually, let's just put them inside for now or use a wrapper */}
            </div>

            {/* Drag Handle - Always visible or on hover */}
            <div
                {...attributes}
                {...listeners}
                style={{
                    position: 'absolute',
                    top: '50%',
                    left: '-24px',
                    transform: 'translateY(-50%)',
                    cursor: 'grab',
                    padding: '4px',
                    color: 'var(--text-muted)',
                }}
            >
                <GripVertical size={16} />
            </div>

            {/* Delete Button */}
            <button
                onClick={() => onDelete?.(id)}
                style={{
                    position: 'absolute',
                    top: '50%',
                    right: '-32px',
                    transform: 'translateY(-50%)',
                    padding: '4px',
                    color: 'var(--error)',
                    cursor: 'pointer',
                }}
            >
                <Trash2 size={16} />
            </button>
        </div>
    );
}
