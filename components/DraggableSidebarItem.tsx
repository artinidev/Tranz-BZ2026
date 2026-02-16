import React from 'react';
import { useDraggable } from '@dnd-kit/core';
import SidebarWidgetPreview from './SidebarWidgetPreview';

interface DraggableSidebarItemProps {
    id: string;
    type: string;
    label: string;
    icon?: React.ReactNode;
    data?: Record<string, any>;
}

export default function DraggableSidebarItem({ id, type, label, icon, data }: DraggableSidebarItemProps) {
    const { attributes, listeners, setNodeRef, transform } = useDraggable({
        id: id,
        data: data || {
            type: type,
            isSidebarItem: true,
        },
    });

    const style = transform ? {
        transform: `translate3d(${transform.x}px, ${transform.y}px, 0)`,
    } : undefined;

    return (
        <div ref={setNodeRef} style={style} {...listeners} {...attributes}>
            <div style={{ marginBottom: '4px', fontSize: '0.75rem', fontWeight: 500, color: 'var(--text-secondary)' }}>
                {label}
            </div>
            <SidebarWidgetPreview type={type} initialProps={data?.initialProps} />
        </div>
    );
}
