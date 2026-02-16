import React from 'react';

interface GridItem {
    title: string;
    description: string;
    icon?: string; // Could be an image URL or icon name
}

interface GridWidgetProps {
    title?: string;
    columns?: 2 | 3 | 4;
    items?: GridItem[];
    [key: string]: any;
}

export default function GridWidget({
    title = 'Services',
    columns = 3,
    items = [
        { title: 'Service 1', description: 'Lorem ipsum dolor sit amet.' },
        { title: 'Service 2', description: 'Consectetur adipiscing elit.' },
        { title: 'Service 3', description: 'Sed do eiusmod tempor incididunt.' },
    ],
    ...props
}: GridWidgetProps) {
    return (
        <div style={{ padding: '40px 20px', backgroundColor: '#fff' }} {...props}>
            {title && <h2 style={{ textAlign: 'center', marginBottom: '40px', fontSize: '2rem', fontWeight: 700 }}>{title}</h2>}

            <div style={{
                display: 'grid',
                gridTemplateColumns: `repeat(${columns}, 1fr)`,
                gap: '24px',
            }}>
                {items.map((item, index) => (
                    <div key={index} style={{
                        display: 'flex',
                        flexDirection: 'column',
                        alignItems: 'center',
                        textAlign: 'center',
                        gap: '12px'
                    }}>
                        <div style={{
                            width: '64px',
                            height: '64px',
                            borderRadius: '50%',
                            backgroundColor: '#f5f5f5',
                            display: 'flex',
                            alignItems: 'center',
                            justifyContent: 'center',
                            fontSize: '1.2rem',
                            fontWeight: 700,
                            color: 'var(--primary)'
                        }}>
                            {index + 1}
                        </div>
                        <h3 style={{ margin: 0, fontSize: '1.2rem', fontWeight: 600 }}>{item.title}</h3>
                        <p style={{ margin: 0, fontSize: '0.9rem', color: 'var(--text-secondary)', lineHeight: 1.5 }}>{item.description}</p>
                    </div>
                ))}
            </div>
        </div>
    );
}
