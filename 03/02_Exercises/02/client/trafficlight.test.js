const request = require('supertest');
const app = require('../backend');

describe("GET /api/welcome", () => {
    it("welcome message", async () => {
        const response = await request(app)
            .get('/api/welcome')
            .expect(200);

        expect(response.body).toEqual({
            message: 'Welcome to Traffic-Light!',
            status: 'success'
        });
    });
});

describe("GET /api/trafficlight", () => {
    it("out of order", async () => {
        const response = await request(app)
            .get('/api/trafficlight')
            .expect(200);

        expect(response.body).toEqual({
            message: 'OUT OF ORDER',
            status: 'success'
        });
    });
});

describe("GET /api/trafficlight/:color", () => {
    it("red", async () => {
        const response = await request(app)
            .get('/api/trafficlight/red')
            .expect(200);

        expect(response.body).toEqual({
            message: "DON'T WALK!",
            status: 'success'
        });
    });

    it("green", async () => {
        const response = await request(app)
            .get('/api/trafficlight/green')
            .expect(200);

        expect(response.body).toEqual({
            message: 'WALK!',
            status: 'success'
        });
    });
    
    it("orange", async () => {
        const response = await request(app)
            .get('/api/trafficlight/orange')
            .expect(200);

        expect(response.body).toEqual({
            message: 'ATTENTION!',
            status: 'success'
        });
    });
});

