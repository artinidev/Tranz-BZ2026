import { Type, Image, MousePointerClick, Minus, AlignLeft, AlignCenter, Quote, Columns, Layout, LayoutTemplate, Grid, Users } from 'lucide-react';
import React from 'react';

export type WidgetVariant = {
    id: string;
    type: string;
    label: string;
    icon: React.ReactNode;
    initialProps?: Record<string, any>;
};

export type WidgetCategory = {
    title: string;
    items: WidgetVariant[];
};

export const WIDGET_VARIANTS: WidgetCategory[] = [
    {
        title: 'Typography',
        items: [
            {
                id: 'text-paragraph',
                type: 'text',
                label: 'Paragraph',
                icon: <AlignLeft size={16} />,
                initialProps: { content: 'Start writing your newsletter content here...' }
            },
            {
                id: 'text-heading',
                type: 'text',
                label: 'Heading',
                icon: <Type size={16} />,
                initialProps: { content: '<h2 style="margin:0">Big Heading</h2>' } // We might need to handle HTML or rich text later
            },
            {
                id: 'text-quote',
                type: 'text',
                label: 'Quote',
                icon: <Quote size={16} />,
                initialProps: { content: '<blockquote style="border-left: 4px solid var(--primary); padding-left: 16px; font-style: italic;">"Insert inspiring quote here"</blockquote>' }
            },
        ]
    },
    {
        title: 'Media',
        items: [
            {
                id: 'image-full',
                type: 'image',
                label: 'Full Width Image',
                icon: <Image size={16} />,
                initialProps: { style: { width: '100%' } }
            },
            // We'll need to implement layout support for these next two
            // For now, let's just have basic image
        ]
    },
    {
        title: 'Buttons',
        items: [
            {
                id: 'button-primary',
                type: 'button',
                label: 'Primary Button',
                icon: <MousePointerClick size={16} />,
                initialProps: { label: 'Call to Action', color: 'var(--primary)', textColor: '#ffffff' }
            },
            {
                id: 'button-outline',
                type: 'button',
                label: 'Outline Button',
                icon: <MousePointerClick size={16} />,
                initialProps: { label: 'Learn More', color: 'transparent', textColor: 'var(--primary)', style: { border: '2px solid var(--primary)' } }
            },
        ]
    },
    {
        title: 'Layout',
        items: [
            {
                id: 'divider-line',
                type: 'divider',
                label: 'Divider Line',
                icon: <Minus size={16} />,
                initialProps: { line: true, height: 32 }
            },
            {
                id: 'divider-spacer',
                type: 'divider',
                label: 'Spacer',
                icon: <Layout size={16} />,
                initialProps: { line: false, height: 64 }
            },
        ]
    },
    {
        title: 'Ready Sections',
        items: [
            {
                id: 'welcome',
                type: 'hero',
                label: 'Welcome',
                icon: <LayoutTemplate size={16} />,
                initialProps: {
                    title: 'LOREM',
                    subtitle: 'MINIMAL PRESENTATION TEMPLATE',
                    buttonText: '',
                    align: 'center',
                    backgroundColor: '#ffffff',
                    textColor: '#000000'
                }
            },
            {
                id: 'about-us',
                type: 'feature',
                label: 'About Us',
                icon: <Image size={16} />,
                initialProps: {
                    title: 'About Us',
                    text: 'We offer the full spectrum of services to help.',
                    imagePosition: 'right'
                }
            },
            {
                id: 'services',
                type: 'grid',
                label: 'Services',
                icon: <Grid size={16} />,
                initialProps: {
                    title: 'Services',
                    columns: 3,
                    items: [
                        { title: '01', description: 'Lorem Example' },
                        { title: '02', description: 'Lorem Example' },
                        { title: '03', description: 'Lorem Example' }
                    ]
                }
            },
            {
                id: 'team',
                type: 'grid',
                label: 'Our Team',
                icon: <Users size={16} />,
                initialProps: {
                    title: 'Our Team',
                    columns: 4,
                    items: [
                        { title: 'John', description: 'CEO' },
                        { title: 'Mary', description: 'CTO' },
                        { title: 'Will', description: 'Designer' },
                        { title: 'Holly', description: 'Dev' }
                    ]
                }
            }
        ]
    }
];
