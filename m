Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797297610;
	b=gpTm5oIBF1PpbIa/pNL5OZrmtmw4bB4+azgOROZkps2oilBcen89gp5pdw9eIvgLFdcV
	 FtkAqvZpvigbkBVICDC8neTyCvShs+B5W77GNpSTWTFuIUPB3kDrHHeM4Msaa0LuL9Oai
	 FZ4zdAG1Ch+e1zBDZNffiRj3u9WprIlMZypFOosoaaDyXDS6UrD9ivgtV9VsAMBWQI2Z8
	 xx8wT2fjW8H8HlQvIdrEgsBI18T/PGUQekmjTiVWNKhHqtnm2sGrni+L36mC9xYy6i0pY
	 gBUOFMV1TnkLsPTYp0CHdHFz06C0d6zXAlzQE+V9d7/IS+1Vz+4ns5XvIS8xdTvoQDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297610;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=RRemq4b454LKoyrVu9PCVCl7o107/mawypjNRl7dwM8=;
	b=3yBmsLX9PLh/rOzFt4PK9Wem4V3UdOF11xXXji5oKH8Jy03awcXCmilCEUrG/RuuA5pU
	 SQEsFRciTP5jfmBOWKniccgf5OLzDHroNgVvC87ydjj5AzsphlzXpaurtMzE7uBXrkQRn
	 MzeBFKssaNydWxoeQb22hLjuGgLgCLP9dIFZsseifNwLdlx0pL8Wy/cF8hgs3BlOrXvAz
	 ekYGscC9+JV2/jVuInuPxjG0Yv8p02MsK7Djm+bRbi2+4RLL81BnSa8AOWWmUKA6uSTx/
	 hAO/MNhQ8Zhfb0OQBFQl4dIVeq23LdV6wOw175kQ0La7EzQkGPtl/mQ+GBcMLYx7fxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jOkFOpz+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F93C606A331;
	Tue, 15 Dec 2026 01:20:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jOkFOpz+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2736C1F01565;
	Tue, 15 Dec 2026 01:20:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797297610;
	bh=RRemq4b454LKoyrVu9PCVCl7o107/mawypjNRl7dwM8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=jOkFOpz+tnvh+ThBhkp8gj5u+zOQm4Gss4Zfc1nhFeg6nqqTIqo+ZyLW9KBivIfc6
	 6Fy+cDAx3sF84OkHYlXFXpFBmtcLZdE8ptf2JuHOQCUSFK5G5JVK70IecclECZvJNs
	 FNqi5LNP+oJelYYsmJmixLQKIIhSQIqTTEDRijFI3OATc+HqZ/0LYxux9P5OVkk7kC
	 xGz2Bcw8eCAhOxk5dz1Xeb6dk1dAFm4Wfl38cXsGR4bifUen770R6lmwtmbvoZlFa8
	 oGo68KKvrQIR5Yf6l93JLcy8v9knxYvjEKFtoCUfz7F1BUJY8FeuDrooSXlxm7x6Xc
	 KSjgSyzH3q62g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CA503805DAD;
	Tue, 15 Dec 2026 01:20:10 +0000 (UTC)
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
Subject: Re: [PATCH net 0/9] mptcp: misc fixes for v7.4-rc8
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179729760890.3778592.2981695070424103942.git-patchwork-notify@kernel.org>
Date: Tue, 15 Dec 2026 01:20:08 +0000
References: 
 <20261209-net-mptcp-misc-fixes-7-4-rc8-v1-0-60e7d20d3bb6@kernel.org>
In-Reply-To: 
 <20261209-net-mptcp-misc-fixes-7-4-rc8-v1-0-60e7d20d3bb6@kernel.org>
To: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Cc: martineau@kernel.org, geliang@kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, fw@strlen.de, netdev@vger.kernel.org,
 mptcp@lists.linux.dev, mason@kernel.org, stable@vger.kernel.org

Hello:

This series was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed, 09 Dec 2026 13:28:46 +0100 you wrote:
> Here are some unrelated fixes:
> 
> - Patch 1: in a memory shortage, retry pushing the data left unsent, not
>   to stall an idle connection. A fix for a fix introduced in v6.19 and
>   backported to v6.1.
> 
> - Patch 2: after a fallback to TCP, send a reset when closing with
>   unread data, as TCP does: the peer got a truncated stream, followed by
>   EOF. A fix for a fix introduced in v6.18 and backported to v6.1.
> 
> [...]

Here is the summary with links:
  - [net,1/9] mptcp: arm the rtx timer if a push leaves data behind
    https://git.kernel.org/netdev/net/c/29a4a1f948e9
  - [net,2/9] mptcp: reset the subflow on abort after fallback
    https://git.kernel.org/netdev/net/c/595c602643cd
  - [net,3/9] mptcp: start close timeout on initial sf shutdown
    https://git.kernel.org/netdev/net/c/7ec9d7df2f8c
  - [net,4/9] mptcp: drop non-MP_JOIN cookie ACKs on PM listeners
    https://git.kernel.org/netdev/net/c/7655122a008a
  - [net,5/9] mptcp: close a subflow reset for a bad mapping
    https://git.kernel.org/netdev/net/c/41cded202ca5
  - [net,6/9] mptcp: send the infinite map in a single segment
    https://git.kernel.org/netdev/net/c/b1be7850ce93
  - [net,7/9] mptcp: do not fallback while old data is in flight
    https://git.kernel.org/netdev/net/c/a153469511b7
  - [net,8/9] mptcp: stop resending data to a peer that fell back
    https://git.kernel.org/netdev/net/c/95c616c962fb
  - [net,9/9] mptcp: don't resend data acked without MPTCP opts
    https://git.kernel.org/netdev/net/c/2bf5f1f400fa

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


