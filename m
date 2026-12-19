Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797723039;
	b=Du1MPXHq8hMW9NhOumM8At/iun5R+EqcT5q5HZlJpO6GARwHSYvkStZNeGR0C7mFW8uf
	 g/QKLV/6U8qyQe5CtwiFYnhKJPBcbCRa7CndYJEWJeDpKH1CKoTpAiqllIxNnygtiMZU6
	 BAeVH0K4apJSnGbjPadTpvSvhxt0gYpjg94vPWFfGGr34pwt6ijyHxNWfSHpkVuM4V+rR
	 8AgX4ZtmgEiZk2z5v66yuDrzqbyvSiI7XzYmv58YhlBEL9mv2RBjEowDjOzEWasy2utdu
	 k6mfSQ6QfaNXRCzuz1jZJlY4/Q1+Kbfg8sjfXv6qHrn43/nWfN5XlPXqPNLHo76XTyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797723039;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=e4Bno+zxrE+YREuI1kMhqXUmZAjwiSxm9W2hbbuoFMo=;
	b=p2IGhnddbYRfZOHrgeOWEdDROdq8jv+GfLx4lRXnfAgVwrGzPiLGVaqrUO5M3XwjZmlB
	 CofSWKjQv5gELyTxMEYLpI9qkeULUu9VFOdeV2XNaDPPXmH28fw/XRbQJaBl0DCydQpJW
	 YsS7uguQogttGqK16izO77Nhgw64Sjg+Z2iSE15NKSGAiZThQJbZ5Kc8fkIj4sE1OvMlw
	 jw4AIJhyd7OEAKWH1Y181zuED1MGgqQh+DeqGaRyIk+ROmzaZCDqdPJmLYOlblUIZNSy1
	 mxQ4pjAPrFd+taFCLXAkVAq/ZmCSqVAV/KumXGKHRFWv9LxEI2dPy0dOWzFkvvQjxYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T658cBlZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35837606A32F;
	Sat, 19 Dec 2026 23:30:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T658cBlZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 015A51F000D9;
	Sat, 19 Dec 2026 23:30:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797723039;
	bh=e4Bno+zxrE+YREuI1kMhqXUmZAjwiSxm9W2hbbuoFMo=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=T658cBlZUFyvv0fUp0+szCrVAK+LFuq+jUCIhgtAF4GvfCd4Of07LORj/JFaekoBW
	 IEx39Gxz3XxWuU/Ji9ikL9W2Qizj8gZY6fagv16qrZ4ECspPDqvQSoWrx68Ci/GuZS
	 q1G8HB5FhzaoFtJvr0nXfPXfdpFKZinUtpuhm4FT+llmu4C6YcGgw6ZkVj3clrL+3v
	 +oNNPo6tDDodIQKesE98mX9YRZfM0l2SGxCyjB68ObTLzJiYh/QGwwej7YuM7Rx9yt
	 m/N8BFadTNBcr2aaDqJeEbhGT0Tm1hhcbK3qbT1Ry0VrMlzdIxwWKbbOJC80WGzw3d
	 N6PezyBb4qqcg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9E2C39D5FD8;
	Sat, 19 Dec 2026 23:30:38 +0000 (UTC)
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
Subject: Re: [PATCH net 0/9] mptcp: misc fixes for v7.5-rc0
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179772303742.2519179.9844667574057237815.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 23:30:37 +0000
References: 
 <20261215-net-mptcp-misc-fixes-7-5-rc0-v1-0-39063154cdfb@kernel.org>
In-Reply-To: 
 <20261215-net-mptcp-misc-fixes-7-5-rc0-v1-0-39063154cdfb@kernel.org>
To: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Cc: martineau@kernel.org, geliang@kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, dcaratti@redhat.com, cpaasch@openai.com, fw@strlen.de,
 dmytro@shytyi.net, netdev@vger.kernel.org, mptcp@lists.linux.dev,
 stable@vger.kernel.org, mason@kernel.org, kyuwoncho18@gmail.com

Hello:

This series was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Tue, 15 Dec 2026 17:47:05 +0100 you wrote:
> Here are some unrelated fixes:
> 
> - Patch 1: avoid reading past truncated MPTCP options. A fix for v5.6.
> 
> - Patch 2: process a DATA_FIN received with old data: it might never be
>   acked, and the reader never get the EOF. A fix for v5.9.
> 
> [...]

Here is the summary with links:
  - [net,1/9] mptcp: options: avoid reading past short options
    https://git.kernel.org/netdev/net/c/eacf9e7b9b0f
  - [net,2/9] mptcp: process a DATA_FIN received with old data
    https://git.kernel.org/netdev/net/c/a6cccc9efde0
  - [net,3/9] mptcp: force the charge for the first skb of a subflow
    https://git.kernel.org/netdev/net/c/50b325ca1c4f
  - [net,4/9] mptcp: set SEND_SHUTDOWN on close by an sf error
    https://git.kernel.org/netdev/net/c/765cf4824941
  - [net,5/9] mptcp: keep room for infinite map after fallback
    https://git.kernel.org/netdev/net/c/6358def5d525
  - [net,6/9] mptcp: let TCP send orphan data after fallback
    https://git.kernel.org/netdev/net/c/56d0b17bd297
  - [net,7/9] mptcp: fix TFO SIOCINQ overflow in mptcp_inq_hint
    https://git.kernel.org/netdev/net/c/4d7816260f9e
  - [net,8/9] mptcp: pm: kernel: count endpoint listeners as sockets in use
    https://git.kernel.org/netdev/net/c/cb4bbd9a3c87
  - [net,9/9] mptcp: continue the last mapping after a fallback
    https://git.kernel.org/netdev/net/c/e7de101892eb

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


