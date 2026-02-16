import React, { useState } from 'react';
import { ChevronDown, ChevronRight } from 'lucide-react';
import DraggableSidebarItem from './DraggableSidebarItem';
import { WIDGET_VARIANTS, WidgetCategory } from '@/lib/widget-variants';

export default function Sidebar() {
    const [openCategories, setOpenCategories] = useState<Record<string, boolean>>({
        'Typography': true,
        'Media': true,
        'Buttons': true,
        'Layout': true,
    });

    const toggleCategory = (title: string) => {
        setOpenCategories(prev => ({
            ...prev,
            [title]: !prev[title]
        }));
    };

    return (
        <div style={{ display: 'flex', flexDirection: 'column', gap: '8px' }}>
            {WIDGET_VARIANTS.map((category: WidgetCategory) => (
                <div key={category.title} style={{ marginBottom: '8px' }}>
                    <button
                        onClick={() => toggleCategory(category.title)}
                        style={{
                            display: 'flex',
                            alignItems: 'center',
                            width: '100%',
                            padding: '8px 0',
                            background: 'none',
                            border: 'none',
                            cursor: 'pointer',
                            color: 'var(--text-secondary)',
                            fontWeight: 600,
                            fontSize: '0.875rem',
                            textTransform: 'uppercase',
                            letterSpacing: '0.05em',
                        }}
                    >
                        {openCategories[category.title] ? <ChevronDown size={14} style={{ marginRight: '8px' }} /> : <ChevronRight size={14} style={{ marginRight: '8px' }} />}
                        {category.title}
                    </button>

                    {openCategories[category.title] && (
                        <div style={{
                            paddingLeft: '8px',
                            display: 'grid',
                            gridTemplateColumns: '1fr 1fr',
                            gap: '12px'
                        }}>
                            {category.items.map((item) => (
                                <DraggableSidebarItem
                                    key={item.id}
                                    id={item.id}
                                    type={item.type}
                                    label={item.label}
                                    icon={item.icon}
                                    // We need to pass initialProps somehow, but DraggableSidebarItem uses useDraggable
                                    // We'll update DraggableSidebarItem to accept data prop or handle it in drag start
                                    data={{
                                        type: item.type,
                                        variant: item.id,
                                        initialProps: item.initialProps,
                                        isSidebarItem: true,
                                    }}
                                />
                            ))}
                        </div>
                    )}
                </div>
            ))}
        </div>
    );
}
