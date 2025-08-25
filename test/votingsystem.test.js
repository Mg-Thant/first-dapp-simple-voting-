const VotingSystem = artifacts.require("VotingSystem");

contract("VotingSystem", async () => {

    it("Check initial data", async () => {
        const vs = await VotingSystem.new();
        const initialDataForCandidate = await vs.getCandidates();
        const initialDataForRegister = await vs.getCandidateIsRegister();
        assert.equal(initialDataForCandidate.length, 1);
        assert.equal(initialDataForCandidate[0].name, "Initial data for empty array");
        assert.equal(initialDataForRegister, false);
    });

    it("registers candidate", async () => {
        const vs = await VotingSystem.new();
        await vs.registerCandidate("Bob");
        await vs.registerCandidate("Alice");
        const c1 = await vs.candidates(0);
        const c2 = await vs.candidates(1);
        assert.equal(c1.name, "Bob");
        assert.equal(c2.name, "Alice");
    });
});