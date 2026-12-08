Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796733008;
	b=YVUpWnJOr1d25ILM/jsNXfYMnJz+QNsWOifnhONMOtv6CNPVsPZqGSDzO02itGnOjB9n
	 PI8NmrPW4M58oTJfjNli2bntC/YM9ddYfU5qsQClfFXTvImTOvMqTpUsdDRuWqnr+qRd5
	 +gX9Bg7h52sp+Ch7fGFYn1pDZi3rZxm8cG1z6FCVtvse9DUGKy7C2RLpEINIivsnIvyxC
	 PxFQYvqQhKVfIhEEDZ5x1zTYHnyGu5lLup+cHKwzK7HiqDt0b2LqtFIZgYa5wWEWs+TJ5
	 acOEjKZc9PKcQ5V7uGNiVxm+26Dq4xx0yd2n24QxSCsizxAWOefzrdkS0KSjs+qbLVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733008;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=ZNdzXg28kpfBjYePxFAst0RpN1eeQeV7TU/ov7+VN2g=;
	b=YmQN13dlUMsekDb2P8M31RJ1brXJuDfmXHOVKWpI9iXaZSiLMH5IscmAOD+LlNxumP+X
	 JswAJc1TeSnH6rpiN+iIgI9cG74YoUib+Li3MwsaMUmeTfbcEuWuV9o1MEHEMyXvH9lo/
	 z621Z9A62cN7JzqIxVmVxCNceEu3rweUghh4iVNLEqUYeYKsutqlIsMm2U6FsuLC0Yusm
	 DrEPgNWYxxUTDWb8CgrdVsQuzrjK6VtghxHQu9OEQRQlkvdH2gCOwfAcQ/7MdITE4oPWm
	 cpQIA87UpuLro2ZeP9lT8rkI01shMeqxTyESRZaBulbkXlQlJ0xcqOtk3nPQI/S9Pxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NANqzZJy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 620BF606A334;
	Tue,  8 Dec 2026 12:30:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NANqzZJy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E20A81F0092B;
	Tue,  8 Dec 2026 12:30:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796733008;
	bh=ZNdzXg28kpfBjYePxFAst0RpN1eeQeV7TU/ov7+VN2g=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=NANqzZJyd8uKUelq3SjvVblOW7uCZURWMogaZrO1CUv4/qKiPOF8GnQvFe9SJPCSQ
	 f9HxthNJczwCI+ImlBy5lFgysZllv/fzQPxCL81w9UlsEekdk14Ad9AldnrqOpVJt5
	 MXQVweVs/1fwoaU0PsF/HZl9ERFlyyznMpp/0lM8HeHh73d0GikM2K284CHwKrtddZ
	 FmnbAY5lsws/cSCFhOnCLF9FRGCOQbIp+hLHhYcwhN1TUG3QoZoZO/D8Cnj9dlLjbO
	 WkE0O2mJ4I5eseTyOe1Aq+HIVLbYkVqiNwSlR7wzJVqf224Q7IhHReOpzYbnGUXrM5
	 XeNWk+Mx3deZw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3C813808236;
	Tue,  8 Dec 2026 12:30:07 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net 0/9] mptcp: misc fixes for v7.4-rc7
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179673300665.679787.13089612821020779073.git-patchwork-notify@kernel.org>
Date: Tue, 08 Dec 2026 12:30:06 +0000
References: 
 <20261202-net-mptcp-misc-fixes-7-4-rc7-v1-0-9f03efcb1a17@kernel.org>
In-Reply-To: 
 <20261202-net-mptcp-misc-fixes-7-4-rc7-v1-0-9f03efcb1a17@kernel.org>
To: Matthieu Baerts <matttbe@kernel.org>
Cc: martineau@kernel.org, geliang@kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, dcaratti@redhat.com, netdev@vger.kernel.org,
 mptcp@lists.linux.dev, stable@vger.kernel.org, yimingqian591@gmail.com,
 mason@kernel.org

Hello:

This series was applied to netdev/net.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Wed, 02 Dec 2026 22:29:30 +0100 you wrote:
> Here are some unrelated fixes:
> 
> - Patch 1: avoid a warning when removing MPTCP endpoints in a specific
>   case. A fix for a fix introduced in v6.18 and backported to v5.15.
> 
> - Patches 2-5: do not reset an orphan while it can still send its data,
>   also after a fallback, but limit it with a closed window, and count it
>   as TCP does, so that tcp_max_orphans limits it too. Also return EOF
>   after a DATA_FIN followed by a reset, as TCP does. Fixes for v5.11.
> 
> [...]

Here is the summary with links:
  - [net,1/9] mptcp: pm: kernel: c-flag: keep local_addr_used in sync
    https://git.kernel.org/netdev/net/c/0311dc00b4c1
  - [net,2/9] mptcp: keep an orphan while it can send its data
    https://git.kernel.org/netdev/net/c/f5b764f45072
  - [net,3/9] mptcp: limit an orphan probing a zero window
    https://git.kernel.org/netdev/net/c/0d3e282cfc35
  - [net,4/9] mptcp: count orphans as TCP does
    https://git.kernel.org/netdev/net/c/8d0127f2d6f4
  - [net,5/9] mptcp: return EOF after a DATA_FIN, as TCP does
    https://git.kernel.org/netdev/net/c/de40645ec9a2
  - [net,6/9] mptcp: wake up blocked senders when no sf left
    https://git.kernel.org/netdev/net/c/9b69b178aa4a
  - [net,7/9] mptcp: reclaim forward memory after coalescing skbs
    https://git.kernel.org/netdev/net/c/b59b9d8d190a
  - [net,8/9] mptcp: don't charge a shared page twice at accept()
    https://git.kernel.org/netdev/net/c/224b44824737
  - [net,9/9] mptcp: don't charge the backlog twice at accept()
    https://git.kernel.org/netdev/net/c/29062f1e5fc6

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


