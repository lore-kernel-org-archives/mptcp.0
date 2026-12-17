Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797537010;
	b=FPZai8LXRTluR2w0Bumybu6UBXTZjrZSzJL8dIGJVPf1pjWPbjCKv5y5pKVjIzOxocgb
	 bb74gbAJlDYClWqmZ0IHtrugTOhTwpPSW++IF3nrkN7Q6cu+5EvKtQ2cpQ2FDTKSVMme+
	 99anh3A286YZZfsGG6Wvn3+fYHh5HsjoEXOajPD/sWKqRP0112fY9GTSLXrKSYoGATYr/
	 KQAZoga3ObbLI5zCK5QtVsfHpAo8x4tQlSluK2A2PuwesXUR873ArZsY45u7K0doBU0LG
	 AzsJkkx2qI6LjozyzaC8nvFTfmXqUDGIM1Ic8Levgj/A16TIdAdjYah73qhKXjFsrKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537010;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=dFnCEzOembYGpq3hvRXrvpam8aanK4mYXZ7fSvHh9iE=;
	b=gRk2zz5YtwxbZ8MElys/M4Jx5m877cXqTRVOxLhhWuEKgUFq1hX+GWdr6w687yhoTYdK
	 DsFS9TfQa+lip5dXgMzAoarjcjWg6zPkRvColRTsKLqtU6IruB+eSu3j5WRFFlcajDjhx
	 1W3IB1AQ+UwxhZz75CyYsRsytdeUPcnEq8+3C4ZdgYyI6rwVpK1eCHYV5S+CeLuPkWNJ7
	 qp/3sXYH3UnwUBhsuO/eHWYaKI6bbFYMtSm3htL6+0nFWRNiDyCrM8p7O2viOT5O078t+
	 q34XDQUUcT8f7QoJax7xABTxrz8YS2UZFFP4z4MkpE9aRKgeOr2KIT8fXvJDmNNp7OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=csqNJNAm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2601F606A31D;
	Thu, 17 Dec 2026 19:50:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=csqNJNAm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6EB81F000DC;
	Thu, 17 Dec 2026 19:50:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797537009;
	bh=dFnCEzOembYGpq3hvRXrvpam8aanK4mYXZ7fSvHh9iE=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=csqNJNAmql0ZZuAqMkPEOwaqKPoErTlxPwvR99nTOWj0kNXp9rMdnCJyRWVgWl4+/
	 LGqhArilmg2VTuUiTRKzYadeQVCPxbWQFAULhBot83O8DWq/etPPR8Gg48ipQgtFGt
	 fHyMbrDz6HZ0DGdweUmhYOUq6XDtWn3gWdlH3Ln4kR2qEUR1F1s4BlS4xIp2rUTcHU
	 a1Wiq+vArid5FGKt3Vhqwwo4zQDik6TGDaPvZmxOghbbWVG0Vhroc8CERSV/pg710c
	 mInSqECcFWduAzDAjYdwFPHtA81vi1yGrhCWT2zIpkXtyQte1F/phqhJhr+TZ3lQRE
	 ppRz7lsqyIE4Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACC54380823D;
	Thu, 17 Dec 2026 19:50:09 +0000 (UTC)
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
Subject: Re: [PATCH net v3] ipv4: ignore ICMP errors for IPv6 sockets that
 never
 send IPv4
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179753700824.671388.3340351293169242085.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 19:50:08 +0000
References: <20261216080634.11985-1-juanagusnicco@gmail.com>
In-Reply-To: <20261216080634.11985-1-juanagusnicco@gmail.com>
To: Juan Agustin Niccolini <juanagusnicco@gmail.com>
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, dsahern@kernel.org, idosch@nvidia.com, willemb@google.com,
 horms@kernel.org, ncardwell@google.com, kuniyu@google.com,
 matttbe@kernel.org, martineau@kernel.org, geliang@kernel.org,
 nicoyip.dev@gmail.com, caoruide123@gmail.com, jiayuan.chen@linux.dev,
 fmancera@suse.de, echoowall@gmail.com, imv4bel@gmail.com,
 netdev@vger.kernel.org, mptcp@lists.linux.dev

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed, 16 Dec 2026 03:06:34 -0500 you wrote:
> tcp_v4_err() and udp_err() look up the socket that sent the quoted
> packet by its IPv4 address fields, and can find an IPv6 socket that
> never sends IPv4. Such a socket holds the LOOPBACK4_IPV6 placeholder
> (127.0.0.6) in those fields, which a remote sender can write in the
> quoted header, and a UDP socket bound to :: is found by port alone.
> 
> The IPv4 handler then acts on the IPv6 socket. A Fragmentation Needed
> caches an IPv4 route in it, which the next IPv6 transmit reads as an
> rt6_info, 32 bytes past the end of the rtable:
> 
> [...]

Here is the summary with links:
  - [net,v3] ipv4: ignore ICMP errors for IPv6 sockets that never send IPv4
    https://git.kernel.org/netdev/net/c/10d1066aa67c

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


