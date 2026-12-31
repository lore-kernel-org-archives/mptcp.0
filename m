Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798745410;
	b=FeT50KIkYVxU3Ewer70jlLrUxsXajjNv006mkI1lyzlSaKdF0ILBUAWeYf3mlsYNqZ5m
	 dhqJ+49LHXqAsZ1t/XcylnczDR89TtpxmGbR4Mc5mvdvFx3S2Ax/mfKBDQwc5nAQjZxky
	 mKu/J3sRo6557kUSrlmJO4rkvR4VhVsOUiFCCC9Yhmq7nqBSmAbmSCsvz+PvbK23ur3e2
	 jmEQN+eKIl7uDAWQv8DKwsjN2Gi+vbT7W+LZgUtZ4I9vNIjfP7nT2Re69CgS+mRDJYoje
	 G1SqWYt6x8v6yASSf2VpyOYmTkzpjDnGUd1acCpUCnLTMV8VL83kHE+6PR2AoOrpW6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798745410;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=+Vn1yzBLdaEqs8C7pAoD/UQv4M5DORCT6q38nElYCUs=;
	b=DzAuKejKYhnyAVb7ahfm5LYDk9N0HsKv5R7DJj9dzKOaEODolhdnNByogJBqxtK9e+X3
	 wWbfnwx5b08be0usIrgNsCe3QlbT8/GkDmYsgHq4L27BYod9PM/pAorIu06f0O8R3z6+3
	 NYRI4xSA/xO8dCEVle7SKvdAx+lVwjPpEBFxXGJ9wtMpeJOE3QvoJvRqQfTh3le5XxPKx
	 BIIl0BTGR90mhXHrHCNe6puX31w6bN6k4t5G0L3X7TLPQtKowFGD2ErM5GeC+ec1yIqJH
	 gXvrkT3llVDZgvDG+IO6uTt1Xhc81OSNjqnzDAKMs1w7ogdGTRq9RroyOxm45v1VEgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jQt07jRn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69C34606A31F;
	Thu, 31 Dec 2026 19:30:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jQt07jRn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 422341F000C4;
	Thu, 31 Dec 2026 19:30:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798745410;
	bh=+Vn1yzBLdaEqs8C7pAoD/UQv4M5DORCT6q38nElYCUs=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=jQt07jRn3SFpFC5msBFRyrte0/uotoazLWuTZMW58E4sdSc1b2XELMYy3WrNrfg/M
	 3/cfcdIa0UU6P3xcJB3UjLbvMClPVIse82JP27s3FGRuBZvfQ/RGkWjdmkJYNRloW6
	 O1/vHrvhVm4CSlxSA+ojOTkYtPzloNMkloCQeSHd2n3Il46hZG8hEdiP3TLJJ4gd+P
	 inLxKPIuZ+Qm67i0KbsovR/WGwagcNENd/KjX+/j4t1kvA781x0jfREHJquWgdqem5
	 0kSbLMoYCisZwDdayFnTr01pd32wAaalXksvaXnyKyx7PhuYS/UYc5n08IiN10OS74
	 DdQvV5m1zQ+MQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3CCE2380820F;
	Thu, 31 Dec 2026 19:30:10 +0000 (UTC)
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
Subject: Re: [PATCH net 00/11] mptcp: misc fixes for v7.5-rc1
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179874540903.4157065.1568939831968544866.git-patchwork-notify@kernel.org>
Date: Thu, 31 Dec 2026 19:30:09 +0000
References: 
 <20261230-net-mptcp-misc-fixes-7-5-rc1-v1-0-ab56669a26ee@kernel.org>
In-Reply-To: 
 <20261230-net-mptcp-misc-fixes-7-5-rc1-v1-0-ab56669a26ee@kernel.org>
To: Matthieu Baerts <matttbe@kernel.org>
Cc: martineau@kernel.org, geliang@kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, fw@strlen.de, cuitao@kylinos.cn, netdev@vger.kernel.org,
 mptcp@lists.linux.dev, stable@vger.kernel.org, quanyeyang@proton.me

Hello:

This series was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Wed, 30 Dec 2026 00:28:08 +0100 you wrote:
> Here are some unrelated fixes for v7.5-rc1 (or newer):
> 
> - Patch 1: reset MP_JOIN subflows established with a crossed SYN, as the
>   HMAC of the peer has never been checked. A fix for v5.7.
> 
> - Patch 2: fix corrupted data with MSG_PEEK after a partly peeked skb. A
>   fix for a fix introduced in v6.18 and backported to v6.6.
> 
> [...]

Here is the summary with links:
  - [net,01/11] mptcp: reset MP_JOIN subflows on simult connect
    https://git.kernel.org/netdev/net/c/841a9dbc930c
  - [net,02/11] mptcp: fix MSG_PEEK after a partly peeked skb
    https://git.kernel.org/netdev/net/c/8b69404d4a2c
  - [net,03/11] mptcp: forbid fallback when queuing an MP_JOIN
    https://git.kernel.org/netdev/net/c/8c184cd8ac1b
  - [net,04/11] mptcp: keep mapping when flushing the join list
    https://git.kernel.org/netdev/net/c/54661c7ce5ce
  - [net,05/11] mptcp: close the subflows from the join list
    https://git.kernel.org/netdev/net/c/977a48bdc255
  - [net,06/11] mptcp: close subflows closed while in the join list
    https://git.kernel.org/netdev/net/c/19f34eba3cac
  - [net,07/11] mptcp: detach refused MP_JOIN subflows from the socket
    https://git.kernel.org/netdev/net/c/aa170c6227d1
  - [net,08/11] mptcp: don't pass unmapped data before a reset
    https://git.kernel.org/netdev/net/c/8532f8c95010
  - [net,09/11] mptcp: pm: userspace: don't set accept_subflow
    https://git.kernel.org/netdev/net/c/8095f0c62017
  - [net,10/11] mptcp: pm: bound extra_subflows admission on userspace PM
    https://git.kernel.org/netdev/net/c/8d8a8f4f757e
  - [net,11/11] mptcp: pm: tolerate extra_subflows reset on disconnect
    https://git.kernel.org/netdev/net/c/9729efee048a

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


