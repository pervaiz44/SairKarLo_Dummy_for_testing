package com.sairkarlo.app;

import android.app.Activity;
import android.content.SharedPreferences;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.os.Bundle;
import android.text.InputType;
import android.view.Gravity;
import android.view.View;
import android.widget.ArrayAdapter;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.EditText;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.Spinner;
import android.widget.TextView;
import android.widget.Toast;

import java.text.NumberFormat;
import java.util.Locale;

public class MainActivity extends Activity {
    static final int NAVY = Color.parseColor("#0A2A5E");
    static final int EMERALD = Color.parseColor("#0E9F6E");
    static final int ORANGE = Color.parseColor("#F97316");
    static final int BG = Color.parseColor("#F4F7FA");
    static final int MUTED = Color.parseColor("#5B6B7F");

    LinearLayout content;
    Button[] navBtns = new Button[5];
    String[] navLabels = {"Home", "Hotels", "Cars", "Budget", "Checklist"};

    static class Dest {
        String name, region, about, bestTime, places, costs, img;
        Dest(String n, String r, String a, String b, String p, String c, String i) {
            name = n; region = r; about = a; bestTime = b; places = p; costs = c; img = i;
        }
    }

    Dest[] dests = {
        new Dest("Hunza", "Gilgit-Baltistan",
            "A legendary valley of apricot orchards, ancient forts and snow peaks, watched over by Rakaposhi and Lady Finger. Karimabad is the main town and the best base for exploring.",
            "April to October. Cherry and apricot blossom in April; golden autumn in October.",
            "Baltit Fort, Altit Fort, Eagle's Nest viewpoint, Attabad Lake, Passu Cones, Hussaini Suspension Bridge, Khunjerab Pass (day trip).",
            "Hotel PKR 6,000-25,000/night. Food PKR 2,500/person/day. Local jeep day hire PKR 12,000-18,000.",
            "hunza"),
        new Dest("Skardu", "Gilgit-Baltistan",
            "Gateway to K2 and the great Karakoram. Cold deserts, turquoise lakes and the Indus river make Skardu one of Pakistan's most dramatic destinations.",
            "May to September. Roads and flights are most reliable in summer.",
            "Shangrila Resort (Lower Kachura Lake), Upper Kachura Lake, Katpana Cold Desert, Shigar Fort, Manthokha Waterfall, Deosai Plains (day trip).",
            "Hotel PKR 5,000-22,000/night. Food PKR 2,500/person/day. 4x4 day hire PKR 14,000-20,000.",
            "skardu"),
        new Dest("Naran / Kaghan", "Khyber Pakhtunkhwa",
            "Green meadows, pine forests and the Kunhar river along the Kaghan valley road. A favourite summer escape, only a day's drive from Islamabad.",
            "June to September. Lake Saif-ul-Malook jeeps run in summer; snow closes roads in winter.",
            "Lake Saif-ul-Malook, Lulusar Lake, Babusar Top, Shogran and Siri Paye meadows, Kunhar river rafting.",
            "Hotel PKR 4,500-18,000/night. Food PKR 2,200/person/day. Jeep to Saif-ul-Malook PKR 6,000-9,000 return.",
            "naran")
    };

    // name, area, price, rating, destination index
    String[][] hotels = {
        {"Hunza Serena Inn", "Karimabad, Hunza", "24500", "4.8", "0"},
        {"Eagle's Nest Hotel", "Duikar, Hunza", "9800", "4.6", "0"},
        {"Hunza View Hotel", "Karimabad, Hunza", "6500", "4.3", "0"},
        {"Shangrila Resort", "Lower Kachura, Skardu", "22000", "4.7", "1"},
        {"Skardu Serena Shigar Fort", "Shigar, Skardu", "21000", "4.8", "1"},
        {"Hotel One Skardu", "Airport Road, Skardu", "7500", "4.2", "1"},
        {"Hotel Pine Park", "Main Bazaar, Naran", "8900", "4.4", "2"},
        {"Rose Valley Hotel", "Jheel Road, Naran", "6200", "4.1", "2"},
        {"Arcadian Sprucewoods", "Shogran, Kaghan", "15500", "4.6", "2"}
    };

    // vehicle, seats, price/day, note
    String[][] cars = {
        {"Suzuki Mehran / Alto", "4 seats", "4500", "Best for short local trips"},
        {"Toyota Corolla", "5 seats", "8500", "Comfortable for families"},
        {"Toyota Hiace (Grand Cabin)", "14 seats", "16000", "Ideal for groups"},
        {"Toyota Prado 4x4", "7 seats", "20000", "For Deosai, Khunjerab and rough roads"},
        {"Jeep (Willys / CJ)", "6 seats", "11000", "For Lake Saif-ul-Malook and Siri Paye"}
    };

    String[] packing = {
        "CNIC / Passport copies", "Warm jacket and layers", "Comfortable trekking shoes",
        "Sunscreen and sunglasses", "Power bank and chargers", "Basic medicines and first aid",
        "Water bottle", "Cash in small notes (ATMs are limited)", "Rain cover / umbrella",
        "Camera or phone storage cleared", "Snacks for long drives", "Torch / headlamp"
    };

    int dp(int v) { return (int) (v * getResources().getDisplayMetrics().density + 0.5f); }
    String pkr(long v) { return "PKR " + NumberFormat.getNumberInstance(Locale.US).format(v); }

    GradientDrawable round(int color, int radius) {
        GradientDrawable g = new GradientDrawable();
        g.setColor(color); g.setCornerRadius(dp(radius)); return g;
    }

    TextView tv(String text, int size, int color, boolean bold) {
        TextView t = new TextView(this);
        t.setText(text); t.setTextSize(size); t.setTextColor(color);
        if (bold) t.setTypeface(Typeface.DEFAULT_BOLD);
        return t;
    }

    LinearLayout card() {
        LinearLayout c = new LinearLayout(this);
        c.setOrientation(LinearLayout.VERTICAL);
        c.setBackground(round(Color.WHITE, 14));
        c.setPadding(dp(16), dp(14), dp(16), dp(14));
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
            LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
        lp.setMargins(0, 0, 0, dp(14));
        c.setLayoutParams(lp);
        c.setElevation(dp(2));
        return c;
    }

    Button actionBtn(String label, int color) {
        Button b = new Button(this);
        b.setText(label); b.setTextColor(Color.WHITE); b.setTextSize(15);
        b.setTypeface(Typeface.DEFAULT_BOLD);
        b.setBackground(round(color, 10));
        b.setAllCaps(false);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
            LinearLayout.LayoutParams.MATCH_PARENT, dp(50));
        lp.setMargins(0, dp(10), 0, 0);
        b.setLayoutParams(lp);
        return b;
    }

    void bookingToast() {
        Toast.makeText(this, "Online booking coming soon", Toast.LENGTH_LONG).show();
    }

    @Override protected void onCreate(Bundle saved) {
        super.onCreate(saved);
        LinearLayout root = new LinearLayout(this);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setBackgroundColor(BG);

        // Header with logo
        LinearLayout header = new LinearLayout(this);
        header.setOrientation(LinearLayout.VERTICAL);
        header.setBackgroundColor(Color.WHITE);
        header.setPadding(dp(16), dp(10), dp(16), dp(8));
        ImageView logo = new ImageView(this);
        logo.setImageResource(getResources().getIdentifier("logo", "drawable", getPackageName()));
        logo.setAdjustViewBounds(true);
        LinearLayout.LayoutParams llp = new LinearLayout.LayoutParams(dp(190), LinearLayout.LayoutParams.WRAP_CONTENT);
        logo.setLayoutParams(llp);
        header.addView(logo);
        TextView tag = tv("Discover More. Travel Smarter.", 13, EMERALD, true);
        header.addView(tag);
        root.addView(header);

        ScrollView scroll = new ScrollView(this);
        scroll.setLayoutParams(new LinearLayout.LayoutParams(
            LinearLayout.LayoutParams.MATCH_PARENT, 0, 1f));
        content = new LinearLayout(this);
        content.setOrientation(LinearLayout.VERTICAL);
        content.setPadding(dp(16), dp(16), dp(16), dp(16));
        scroll.addView(content);
        root.addView(scroll);

        // Bottom navigation
        LinearLayout nav = new LinearLayout(this);
        nav.setOrientation(LinearLayout.HORIZONTAL);
        nav.setBackgroundColor(Color.WHITE);
        nav.setElevation(dp(6));
        for (int i = 0; i < 5; i++) {
            final int idx = i;
            Button b = new Button(this);
            b.setText(navLabels[i]); b.setTextSize(13); b.setAllCaps(false);
            b.setBackgroundColor(Color.TRANSPARENT);
            b.setLayoutParams(new LinearLayout.LayoutParams(0, dp(56), 1f));
            b.setOnClickListener(v -> showTab(idx));
            navBtns[i] = b;
            nav.addView(b);
        }
        root.addView(nav);
        setContentView(root);
        showTab(0);
    }

    void setNavActive(int idx) {
        for (int i = 0; i < 5; i++) {
            navBtns[i].setTextColor(i == idx ? EMERALD : MUTED);
            navBtns[i].setTypeface(i == idx ? Typeface.DEFAULT_BOLD : Typeface.DEFAULT);
        }
    }

    void showTab(int idx) {
        setNavActive(idx);
        content.removeAllViews();
        if (idx == 0) home();
        else if (idx == 1) hotelsScreen(-1);
        else if (idx == 2) carsScreen();
        else if (idx == 3) budgetScreen();
        else checklistScreen();
    }

    void home() {
        LinearLayout hero = card();
        hero.setBackground(round(NAVY, 14));
        hero.addView(tv("Explore Northern Pakistan", 24, Color.WHITE, true));
        TextView sub = tv("Plan your Hunza, Skardu and Naran/Kaghan trip with hotels, cars and a smart budget planner - all in one place.", 15, Color.parseColor("#D6E4F5"), false);
        sub.setPadding(0, dp(6), 0, 0);
        hero.addView(sub);
        content.addView(hero);

        content.addView(sectionTitle("Top Destinations"));
        for (int i = 0; i < dests.length; i++) {
            final int idx = i;
            LinearLayout c = card();
            c.setPadding(0, 0, 0, dp(14));
            ImageView img = new ImageView(this);
            img.setImageResource(getResources().getIdentifier(dests[i].img, "drawable", getPackageName()));
            img.setScaleType(ImageView.ScaleType.CENTER_CROP);
            img.setLayoutParams(new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, dp(170)));
            c.addView(img);
            LinearLayout inner = new LinearLayout(this);
            inner.setOrientation(LinearLayout.VERTICAL);
            inner.setPadding(dp(16), dp(12), dp(16), 0);
            inner.addView(tv(dests[i].name, 21, NAVY, true));
            inner.addView(tv(dests[i].region, 14, EMERALD, true));
            TextView about = tv(dests[i].about, 14, MUTED, false);
            about.setPadding(0, dp(6), 0, 0);
            inner.addView(about);
            Button b = actionBtn("View Details", EMERALD);
            b.setOnClickListener(v -> destDetail(idx));
            inner.addView(b);
            c.addView(inner);
            content.addView(c);
        }
    }

    TextView sectionTitle(String s) {
        TextView t = tv(s, 20, NAVY, true);
        t.setPadding(0, dp(4), 0, dp(12));
        return t;
    }

    void destDetail(int idx) {
        content.removeAllViews();
        Dest d = dests[idx];
        Button back = actionBtn("< Back to Home", NAVY);
        LinearLayout.LayoutParams blp = (LinearLayout.LayoutParams) back.getLayoutParams();
        blp.setMargins(0, 0, 0, dp(14));
        back.setOnClickListener(v -> showTab(0));
        content.addView(back);

        LinearLayout c = card();
        c.setPadding(0, 0, 0, dp(16));
        ImageView img = new ImageView(this);
        img.setImageResource(getResources().getIdentifier(d.img, "drawable", getPackageName()));
        img.setScaleType(ImageView.ScaleType.CENTER_CROP);
        img.setLayoutParams(new LinearLayout.LayoutParams(
            LinearLayout.LayoutParams.MATCH_PARENT, dp(200)));
        c.addView(img);
        LinearLayout inner = new LinearLayout(this);
        inner.setOrientation(LinearLayout.VERTICAL);
        inner.setPadding(dp(16), dp(14), dp(16), 0);
        inner.addView(tv(d.name, 26, NAVY, true));
        inner.addView(tv(d.region, 15, EMERALD, true));
        inner.addView(labelBody("About", d.about));
        inner.addView(labelBody("Best Time to Visit", d.bestTime));
        inner.addView(labelBody("Top Places", d.places));
        inner.addView(labelBody("Estimated Costs", d.costs));
        Button hotelsBtn = actionBtn("See Hotels in " + d.name, EMERALD);
        hotelsBtn.setOnClickListener(v -> { setNavActive(1); content.removeAllViews(); hotelsScreen(idx); });
        inner.addView(hotelsBtn);
        Button book = actionBtn("Book on WhatsApp", ORANGE);
        book.setOnClickListener(v -> bookingToast());
        inner.addView(book);
        c.addView(inner);
        content.addView(c);
    }

    LinearLayout labelBody(String label, String body) {
        LinearLayout l = new LinearLayout(this);
        l.setOrientation(LinearLayout.VERTICAL);
        l.setPadding(0, dp(12), 0, 0);
        l.addView(tv(label, 16, NAVY, true));
        TextView b = tv(body, 15, MUTED, false);
        b.setPadding(0, dp(3), 0, 0);
        l.addView(b);
        return l;
    }

    void hotelsScreen(int filterDest) {
        content.addView(sectionTitle(filterDest >= 0
            ? "Hotels in " + dests[filterDest].name : "Hotels & Guesthouses"));
        if (filterDest >= 0) {
            Button all = actionBtn("Show All Hotels", NAVY);
            LinearLayout.LayoutParams lp = (LinearLayout.LayoutParams) all.getLayoutParams();
            lp.setMargins(0, 0, 0, dp(14));
            all.setOnClickListener(v -> showTab(1));
            content.addView(all);
        }
        for (String[] h : hotels) {
            if (filterDest >= 0 && Integer.parseInt(h[4]) != filterDest) continue;
            LinearLayout c = card();
            c.addView(tv(h[0], 18, NAVY, true));
            c.addView(tv(h[1], 14, MUTED, false));
            TextView price = tv(pkr(Long.parseLong(h[2])) + " / night    ★ " + h[3], 16, EMERALD, true);
            price.setPadding(0, dp(8), 0, 0);
            c.addView(price);
            Button book = actionBtn("Book on WhatsApp", ORANGE);
            book.setOnClickListener(v -> bookingToast());
            c.addView(book);
            content.addView(c);
        }
        TextView note = tv("Prices are sample estimates for planning. Final rates are confirmed at booking.", 13, MUTED, false);
        content.addView(note);
    }

    void carsScreen() {
        content.addView(sectionTitle("Rent a Car"));
        for (String[] car : cars) {
            LinearLayout c = card();
            c.addView(tv(car[0], 18, NAVY, true));
            c.addView(tv(car[1] + "  •  With driver included", 14, MUTED, false));
            TextView price = tv(pkr(Long.parseLong(car[2])) + " / day", 16, EMERALD, true);
            price.setPadding(0, dp(8), 0, 0);
            c.addView(price);
            c.addView(tv(car[3], 14, MUTED, false));
            Button book = actionBtn("Book on WhatsApp", ORANGE);
            book.setOnClickListener(v -> bookingToast());
            c.addView(book);
            content.addView(c);
        }
        content.addView(tv("Fuel and tolls are charged separately unless agreed in advance. Prices are sample estimates.", 13, MUTED, false));
    }

    Spinner spinner(String[] items) {
        Spinner s = new Spinner(this);
        ArrayAdapter<String> ad = new ArrayAdapter<>(this,
            android.R.layout.simple_spinner_dropdown_item, items);
        s.setAdapter(ad);
        s.setBackground(round(Color.WHITE, 10));
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
            LinearLayout.LayoutParams.MATCH_PARENT, dp(52));
        lp.setMargins(0, dp(4), 0, dp(12));
        s.setLayoutParams(lp);
        return s;
    }

    EditText numberInput(String hint, String def) {
        EditText e = new EditText(this);
        e.setHint(hint); e.setText(def);
        e.setInputType(InputType.TYPE_CLASS_NUMBER);
        e.setBackground(round(Color.WHITE, 10));
        e.setPadding(dp(14), 0, dp(14), 0);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
            LinearLayout.LayoutParams.MATCH_PARENT, dp(52));
        lp.setMargins(0, dp(4), 0, dp(12));
        e.setLayoutParams(lp);
        return e;
    }

    void budgetScreen() {
        content.addView(sectionTitle("Budget Planner"));
        LinearLayout c = card();
        c.addView(tv("Destination", 15, NAVY, true));
        Spinner destSp = spinner(new String[]{"Hunza", "Skardu", "Naran / Kaghan"});
        c.addView(destSp);
        c.addView(tv("Number of Days", 15, NAVY, true));
        EditText daysEt = numberInput("e.g. 5", "5");
        c.addView(daysEt);
        c.addView(tv("Number of Travelers", 15, NAVY, true));
        EditText travEt = numberInput("e.g. 4", "4");
        c.addView(travEt);
        c.addView(tv("Hotel Tier", 15, NAVY, true));
        Spinner tierSp = spinner(new String[]{"Budget", "Comfort", "Premium"});
        tierSp.setSelection(1);
        c.addView(tierSp);
        c.addView(tv("Transport", 15, NAVY, true));
        Spinner transSp = spinner(new String[]{"Rent a Car (with driver)", "Public Transport / Bus", "Own Car"});
        c.addView(transSp);

        LinearLayout result = new LinearLayout(this);
        result.setOrientation(LinearLayout.VERTICAL);

        Button calc = actionBtn("Calculate Budget", EMERALD);
        calc.setOnClickListener(v -> {
            int days = parse(daysEt, 1), trav = parse(travEt, 1);
            if (days < 1) days = 1; if (trav < 1) trav = 1;
            int nights = Math.max(1, days - 1);
            int rooms = (trav + 1) / 2;
            long[] hotelRate = {5500, 11000, 22000};
            long hotel = hotelRate[tierSp.getSelectedItemPosition()] * nights * rooms;
            long food = 2500L * days * trav;
            long transport;
            int t = transSp.getSelectedItemPosition();
            if (t == 0) transport = 12000L * days;
            else if (t == 1) transport = 4500L * trav;
            else transport = 6000L * days;
            long activities = 1500L * days * trav;
            long total = hotel + food + transport + activities;
            result.removeAllViews();
            LinearLayout rc = card();
            rc.setBackground(round(Color.parseColor("#E8F7F0"), 14));
            rc.addView(tv("Estimated Budget - " + destSp.getSelectedItem(), 18, NAVY, true));
            rc.addView(budgetLine("Hotel (" + nights + " nights, " + rooms + " room(s))", hotel));
            rc.addView(budgetLine("Food (" + days + " days, " + trav + " traveler(s))", food));
            rc.addView(budgetLine("Transport", transport));
            rc.addView(budgetLine("Activities & entry tickets", activities));
            TextView tot = tv("Total: " + pkr(total), 22, EMERALD, true);
            tot.setPadding(0, dp(12), 0, 0);
            rc.addView(tot);
            rc.addView(tv("Per person: " + pkr(total / trav) + ". This is a planning estimate; actual costs may vary by season.", 14, MUTED, false));
            result.addView(rc);
        });
        c.addView(calc);
        content.addView(c);
        content.addView(result);
    }

    LinearLayout budgetLine(String label, long value) {
        LinearLayout l = new LinearLayout(this);
        l.setOrientation(LinearLayout.HORIZONTAL);
        l.setPadding(0, dp(8), 0, 0);
        TextView a = tv(label, 15, MUTED, false);
        a.setLayoutParams(new LinearLayout.LayoutParams(0, LinearLayout.LayoutParams.WRAP_CONTENT, 1f));
        l.addView(a);
        l.addView(tv(pkr(value), 15, NAVY, true));
        return l;
    }

    int parse(EditText e, int def) {
        try { return Integer.parseInt(e.getText().toString().trim()); }
        catch (Exception ex) { return def; }
    }

    void checklistScreen() {
        content.addView(sectionTitle("Packing Checklist"));
        SharedPreferences prefs = getSharedPreferences("packing", MODE_PRIVATE);
        LinearLayout c = card();
        for (int i = 0; i < packing.length; i++) {
            final String key = "item" + i;
            CheckBox cb = new CheckBox(this);
            cb.setText(packing[i]);
            cb.setTextSize(16);
            cb.setTextColor(NAVY);
            cb.setChecked(prefs.getBoolean(key, false));
            cb.setPadding(dp(6), dp(10), 0, dp(10));
            cb.setOnCheckedChangeListener((v, checked) ->
                prefs.edit().putBoolean(key, checked).apply());
            c.addView(cb);
        }
        content.addView(c);
        Button reset = actionBtn("Reset Checklist", NAVY);
        reset.setOnClickListener(v -> { prefs.edit().clear().apply(); showTab(4); });
        content.addView(reset);
        TextView note = tv("Your checklist is saved on this phone automatically.", 13, MUTED, false);
        note.setGravity(Gravity.CENTER);
        note.setPadding(0, dp(12), 0, 0);
        content.addView(note);
    }
}
