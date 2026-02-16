'use client';

import React, { useState } from 'react';
import {
  DndContext,
  DragOverlay,
  useSensor,
  useSensors,
  PointerSensor,
  DragStartEvent,
  DragEndEvent,
  useDroppable,
  rectIntersection,
} from '@dnd-kit/core';
import {
  SortableContext,
  verticalListSortingStrategy,
  arrayMove,
} from '@dnd-kit/sortable';
import { generateHTML } from '@/lib/html-generator';
import Sidebar from '../components/Sidebar';
import BuilderLayout from "@/components/BuilderLayout";
import SortableWidget from "@/components/SortableWidget";
import { useHistory } from '@/hooks/useHistory';
import ThemeSettingsPanel, { ThemeSettings } from '@/components/ThemeSettingsPanel';

export interface WidgetItem {
  id: string;
  type: string;
  content?: string;
  props?: Record<string, any>;
}

function CanvasArea({ widgets, onDelete }: { widgets: WidgetItem[], onDelete: (id: string) => void }) {
  const { setNodeRef } = useDroppable({
    id: 'canvas',
  });

  return (
    <div ref={setNodeRef} style={{ minHeight: '100%', paddingBottom: '100px' }}>
      <SortableContext
        items={widgets.map(w => w.id)}
        strategy={verticalListSortingStrategy}
      >
        {widgets.length === 0 && (
          <div style={{ textAlign: 'center', marginTop: '40px', color: 'var(--text-secondary)' }}>
            <h2>Start building your newsletter</h2>
            <p>Drag widgets from the left sidebar to here.</p>
          </div>
        )}
        {widgets.map((widget) => (
          <SortableWidget key={widget.id} id={widget.id} type={widget.type} props={widget.props} onDelete={onDelete} />
        ))}
      </SortableContext>
    </div>
  );
}

export default function Builder() {
  const {
    state: widgets,
    setState: setWidgets,
    undo,
    redo,
    canUndo,
    canRedo,
    resetHistory
  } = useHistory<WidgetItem[]>([]);

  const [activeId, setActiveId] = useState<string | null>(null);
  const [viewMode, setViewMode] = useState<'desktop' | 'mobile'>('desktop');
  const [showSettings, setShowSettings] = useState(false);
  const [theme, setTheme] = useState<ThemeSettings>({
    primaryColor: '#10b981',
    backgroundColor: '#ffffff',
    fontFamily: 'Inter, sans-serif'
  });

  const sensors = useSensors(
    useSensor(PointerSensor, {
      activationConstraint: {
        distance: 8,
      },
    })
  );

  const handleDragStart = (event: DragStartEvent) => {
    setActiveId(event.active.id as string);
  };

  const handleDragEnd = (event: DragEndEvent) => {
    const { active, over } = event;

    if (!over) {
      setActiveId(null);
      return;
    }

    if (active.data.current?.type && over.id === 'canvas') {
      const type = active.data.current.type;
      const initialProps = active.data.current.initialProps || {};

      const newWidget: WidgetItem = {
        id: `widget-${Date.now()}`,
        type,
        props: { ...initialProps }
      };

      setWidgets((items) => [...items, newWidget]);
    }
    else if (active.id !== over.id) {
      setWidgets((items) => {
        const oldIndex = items.findIndex((item) => item.id === active.id);
        const newIndex = items.findIndex((item) => item.id === over.id);
        return arrayMove(items, oldIndex, newIndex);
      });
    }

    setActiveId(null);
  };

  const handleDelete = (id: string) => {
    setWidgets(items => items.filter(item => item.id !== id));
  };

  const handleSave = () => {
    const data = JSON.stringify(widgets, null, 2);
    const blob = new Blob([data], { type: 'application/json' });
    const url = URL.createObjectURL(blob);
    const a = document.createElement('a');
    a.href = url;
    a.download = 'newsletter-design.json';
    document.body.appendChild(a);
    a.click();
    document.body.removeChild(a);
    URL.revokeObjectURL(url);
  };

  const handleLoad = (file: File) => {
    const reader = new FileReader();
    reader.onload = (e) => {
      try {
        const json = JSON.parse(e.target?.result as string);
        if (Array.isArray(json)) {
          resetHistory(json);
        } else {
          alert('Invalid file format');
        }
      } catch (error) {
        alert('Error parsing JSON');
      }
    };
    reader.readAsText(file);
  };

  const handleExport = () => {
    const html = generateHTML(widgets, theme);
    const blob = new Blob([html], { type: 'text/html' });
    const url = URL.createObjectURL(blob);
    const a = document.createElement('a');
    a.href = url;
    a.download = 'newsletter.html';
    document.body.appendChild(a);
    a.click();
    document.body.removeChild(a);
    URL.revokeObjectURL(url);
  };

  return (
    <DndContext
      sensors={sensors}
      collisionDetection={rectIntersection}
      onDragStart={handleDragStart}
      onDragEnd={handleDragEnd}
    >
      <BuilderLayout
        sidebar={<Sidebar />}
        onSave={handleSave}
        onLoad={handleLoad}
        onExport={handleExport}
        onUndo={undo}
        onRedo={redo}
        canUndo={canUndo}
        canRedo={canRedo}
        viewMode={viewMode}
        onViewModeChange={setViewMode}
        onOpenSettings={() => setShowSettings(true)}
      >
        {showSettings && (
          <ThemeSettingsPanel
            settings={theme}
            onUpdate={setTheme}
            onClose={() => setShowSettings(false)}
          />
        )}

        <div className="canvas-area" style={{
          maxWidth: viewMode === 'mobile' ? '375px' : '800px',
          margin: '0 auto',
          transition: 'max-width 0.3s ease',
          backgroundColor: theme.backgroundColor,
          minHeight: '100%',
          boxShadow: viewMode === 'mobile' ? '0 0 20px rgba(0,0,0,0.1)' : 'none',
          fontFamily: theme.fontFamily
        }}>
          <CanvasArea widgets={widgets} onDelete={handleDelete} />
        </div>

        <DragOverlay>
          {activeId ? (
            <div style={{
              padding: '10px',
              backgroundColor: 'white',
              border: '1px solid #ccc',
              borderRadius: '4px',
              boxShadow: '0 4px 12px rgba(0,0,0,0.1)',
              width: '200px'
            }}>
              {activeId.toString().includes('sidebar-') ? 'New Widget' : 'Moving Widget'}
            </div>
          ) : null}
        </DragOverlay>
      </BuilderLayout>
    </DndContext>
  );
}
