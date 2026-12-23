{ pkgs, ... }:
{
  programs.pi-coding-agent = {
    enable = true;
    extraPackages = [ pkgs.nodejs ];
    mutableSettings = true; # pi writes to settings.json itself else homemanager will always have a conflict

    settings = {
      hideThinkingBlock = true;
      defaultThinkingLevel = "low";
      defaultProvider = "openrouter";
      defaultModel = "~deepseek/deepseek-v4-flash-latest";
      packages = [
        "npm:pi-web-access"
        "npm:pi-subagents"
        "npm:billion-context"
        "npm:@dietrichgebert/ponytail"
      ];
    };

    models.providers = {
      remote-ollama = {
        baseUrl = "http://10.20.0.5:8080/v1";
        api = "openai-completions";
        apiKey = "not-needed";
        models = [
          {
            id = "Qwen 4 35B";
            name = "Qwen 4 35B";
            contextWindow = 48128;
            maxTokens = 8192;
          }
        ];
      };

      local-ollama = {
        baseUrl = "http://localhost:11434/v1";
        api = "openai-completions";
        apiKey = "ollama";
        models = [
          {
            id = "qwen3-coder:latest";
            name = "Qwen 3 Coder";
            contextWindow = 32768;
            maxTokens = 8192;
          }
          {
            id = "llama3.2:latest";
            name = "Llama 3.2";
            contextWindow = 8192;
            maxTokens = 4096;
          }
          {
            id = "llama3.3:latest";
            name = "Llama 3.3";
            contextWindow = 32768;
            maxTokens = 8192;
          }
        ];
      };
    };
  };

  programs.zsh.initContent = ''
    [ -r /run/secrets/ai/anthropic_api_key ] && export ANTHROPIC_API_KEY="$(< /run/secrets/ai/anthropic_api_key)"
    [ -r /run/secrets/ai/openai_api_key ] && export OPENAI_API_KEY="$(< /run/secrets/ai/openai_api_key)"
  '';
}
