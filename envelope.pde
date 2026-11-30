class Envelope {
    float x, y, width, height;
    color envelopeColor;
    boolean isOpen = false;
    Envelope(float x, float y, float width, float height) {
        this.x = x;
        this.y = y;
        this.width = width;
        this.height = height;
        this.envelopeColor = color(200, 150, 100);
    }

    void drawEnvelope() {
    if (!isOpen) {
        fill(envelopeColor);
        rectMode(CENTER);
        rect(x, y, width, height, 20); // Draw the envelope body with rounded corners
        triangle(x - width / 2, y - height / 2 , x + width / 2, y - height / 2 , x, y); // Draw the envelope flap
    }
    else {
        fill(envelopeColor);
        rectMode(CENTER);
        rect(x, y, width, height, 0,0,20,20); // Draw the envelope body with rounded corners
        fill(#FFFFFF);
        triangle(x - width / 2, y - height / 2 , x + width / 2, y - height / 2 , x, y - height); // Draw the open envelope reversed flap
        triangle(x - width / 2, y - height / 2 , x + width / 2, y - height / 2 , x, y); // Draw the open envelope reversed flap

    //noote
        }
    }
}