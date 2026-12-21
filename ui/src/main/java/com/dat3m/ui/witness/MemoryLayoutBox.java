package com.dat3m.ui.witness;

import com.dat3m.ui.theme.Theme;
import com.dat3m.ui.witness.WitnessGraph.AllocatedObject;

import javax.swing.*;
import java.awt.*;
import java.util.List;
import java.util.stream.Stream;

// A table of the allocated memory objects that is drawn as part of the graph. Clicking its title collapses it.
final class MemoryLayoutBox {

    private static final List<String> HEADER = List.of("Object", "Address", "Size", "Allocated at");
    private static final int PADDING = 12;
    private static final int TITLE_HEIGHT = 32;
    private static final int ROW_HEIGHT = 18;
    private static final int COLUMN_GAP = 24;
    private static final int MAX_CELL_WIDTH = 360;

    private final JComponent owner;
    private List<List<String>> rows = List.of();
    private boolean collapsed;

    MemoryLayoutBox(JComponent owner) {
        this.owner = owner;
    }

    void setObjects(List<AllocatedObject> objects) {
        rows = objects.stream()
                .map(object -> List.of(object.name(), object.address().toString(), object.size().toString(), object.allocationSite()))
                .toList();
        collapsed = false;
    }

    // Returns whether the point, relative to the box, is on the title.
    boolean isTitle(double x, double y) {
        return !rows.isEmpty() && x >= 0 && y >= 0 && x < getSize().width && y < TITLE_HEIGHT;
    }

    void toggleCollapsed() {
        collapsed = !collapsed;
    }

    Dimension getSize() {
        if (rows.isEmpty()) {
            return new Dimension(0, 0);
        }
        int width = (HEADER.size() - 1) * COLUMN_GAP;
        for (int column = 0; column < HEADER.size(); column++) {
            width += getColumnWidth(column);
        }
        return new Dimension(width + 2 * PADDING, collapsed ? TITLE_HEIGHT : TITLE_HEIGHT + (rows.size() + 1) * ROW_HEIGHT + PADDING);
    }

    private static Font font() {
        return Theme.mono(11f);
    }

    private int getColumnWidth(int column) {
        final FontMetrics metrics = owner.getFontMetrics(font());
        return Stream.concat(Stream.of(HEADER), rows.stream())
                .mapToInt(row -> metrics.stringWidth(row.get(column)))
                .map(width -> Math.min(width, MAX_CELL_WIDTH))
                .max().orElse(0);
    }

    void paint(Graphics2D g2, int x, int y) {
        if (rows.isEmpty()) {
            return;
        }
        final Theme.Palette p = Theme.p();
        final Dimension size = getSize();
        g2.setColor(p.panel());
        g2.fillRoundRect(x, y, size.width, size.height, 12, 12);
        g2.setColor(p.nodeLine());
        g2.setStroke(new BasicStroke(1f));
        g2.drawRoundRect(x, y, size.width, size.height, 12, 12);

        g2.setFont(Theme.tracked(Theme.ui(11f, Font.BOLD), 0.06f));
        g2.setColor(p.muted());
        g2.drawString((collapsed ? "▸" : "▾") + " MEMORY LAYOUT (" + rows.size() + ")", x + PADDING, y + 20);
        if (collapsed) {
            return;
        }

        g2.setFont(font());
        int cellX = x + PADDING;
        for (int column = 0; column < HEADER.size(); column++) {
            final int width = getColumnWidth(column);
            final boolean isNumber = column == 1 || column == 2;
            int baseline = y + TITLE_HEIGHT + 12;
            g2.setColor(p.muted());
            paintCell(g2, HEADER.get(column), cellX, baseline, width, isNumber);
            g2.setColor(p.ink());
            for (List<String> row : rows) {
                baseline += ROW_HEIGHT;
                paintCell(g2, row.get(column), cellX, baseline, width, isNumber);
            }
            cellX += width + COLUMN_GAP;
        }
    }

    private static void paintCell(Graphics2D g2, String text, int x, int baseline, int width, boolean alignRight) {
        final FontMetrics metrics = g2.getFontMetrics();
        final String fitted = fit(text, metrics, width);
        g2.drawString(fitted, alignRight ? x + width - metrics.stringWidth(fitted) : x, baseline);
    }

    private static String fit(String text, FontMetrics metrics, int width) {
        if (metrics.stringWidth(text) <= width) {
            return text;
        }
        int length = text.length();
        while (length > 0 && metrics.stringWidth(text.substring(0, length) + "…") > width) {
            length--;
        }
        return text.substring(0, length) + "…";
    }
}
