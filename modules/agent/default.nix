{ pkgs, ... }:

{
  users.users.quanthai = {
    packages = with pkgs; [
      # Agents
      llm-agents.pi
      llm-agents.antigravity-cli

      # nono sandbox
      llm-agents.nono

      # terminal for AI
      llm-agents.herdr
    ];
  };
}
