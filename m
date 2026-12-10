Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796941234;
	b=4CSHuMRWNUFc8sBJm8yPUv+eDjTh9wcSxRhh803E5CcvAuLQh3tnm3Lich18lMV1ySnX
	 yZZ7h0rYCyIT8wvEosFTJzS/xTmW1M+8l4gxLzHq2SQCEK//ZLJ2Mw5WTFNxvZpQ+POa4
	 /P41Yw6mJ5MWTWRvFX7M9qajY93ksOi4FNXFC8r0G4+pKHR+8rUbrNQwDpp6XH0Cj01QI
	 u5Lp+B49X8LtPV5nTBvYA4ONqDOReYO5s11G73RKUIu5wBCZFPQdPQTvb1vjPRdOcdlN+
	 qtqxVEQsTY6VYv1cJqMwpJhPwBDIYPo1jTDa7vnknq3vIOt2LsSBNrlPFKGVcFW+ROA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796941234;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=0Hs/6otmpHIzIffEXCfBBLpE3oE8tL+RXwyT7u2/TSc=;
	b=0aTR+iJ0//WtJWOQ2gU+/V8fmoPzLAn3Kbdqbaegj552RnCwtsCIBGcJEZ3rAN7G6k8C
	 4ZLc2IIiB8qbTRKz1FZlT3deigKfvRn8doIueB9B8kDxyJa8xs2ZEElWLH0Xvkx2FsIZz
	 FXmwLsyKg8Askb8y1N9Sf9TaOQEXcX7CUq03PVWcY6Zvq4oqh80XRi9kcHfGXNQk59mQL
	 t3PEnEJ70uhvJLV/9iWYJ2aXXGvjMPocn1Pm6Lwh/o7lq443Yq6Ie3mHkyds1ZLHxH7JD
	 Rxo2I6/0ALm675kUCQK7JxvsRKDcaHhRGPPIlhf6O67vVt++ur0tLy7hAhjY+B1N2Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f3zWIm5d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36CAD606A31A;
	Thu, 10 Dec 2026 22:20:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f3zWIm5d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B53B21F00A07;
	Thu, 10 Dec 2026 22:20:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796941234;
	bh=0Hs/6otmpHIzIffEXCfBBLpE3oE8tL+RXwyT7u2/TSc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=f3zWIm5ddwOY7qompZ8eqH9qFIpblGKqe6sKYIjuUdl7lihPEwiDWCtNygb3Ih4m5
	 fCSF5TyKBNC81uAyMP5kNrLeaQNylO4HaMKxr7ATTY6EDHPOpeUG4Ag1V90mA7jjmq
	 0zIkAL7opFrBsoHzvpdu2q1MmteltVlYy/eZuZvwsMh9zDOscArB1hfi5dXh5+MNV0
	 75kZfhYo+jGZ6nmSe8QQNmoL+HyU9UFBVNA5x+6JC2ocKoNH67EYaJAg7jXsfbghQA
	 P6Kv1rlUCrGk9uyP/6KAwm2+3ze5UvibAgsHx41jH3aEQWsYwO0byD8pyQZIp1Z+u/
	 mb4JWAKyxXwfQ==
Message-ID: <211bab49-d507-4dae-8dc4-3c0fbf656380@kernel.org>
Date: Thu, 10 Dec 2026 23:19:49 +0100
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird Beta
Subject: Re: [PATCH net 0/9] mptcp: misc fixes for v7.4-rc8
Content-Language: fr
To: Mat Martineau <martineau@kernel.org>
Cc: Geliang Tang <geliang@kernel.org>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Florian Westphal <fw@strlen.de>, netdev@vger.kernel.org,
 mptcp@lists.linux.dev, Chris Mason <mason@kernel.org>, stable@vger.kernel.org
References: <20261209-net-mptcp-misc-fixes-7-4-rc8-v1-0-60e7d20d3bb6@kernel.org>
From: Matthieu Baerts <matttbe@kernel.org>
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <20261209-net-mptcp-misc-fixes-7-4-rc8-v1-0-60e7d20d3bb6@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hello,

On 09/12/2026 13:28, Matthieu Baerts (NGI0) wrote:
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
> - Patch 3: start the close timeout when only the initial subflow is
>   left, and has been shut down, e.g. after a FIN without DATA_FIN:
>   send() or recv() calls stayed blocked for good. A fix for a fix
>   introduced in v6.6 and backported to v6.1.
> 
> - Patch 4: with SYN cookies, do not let ACKs without MP_JOIN fill the
>   accept queue of the listener of a port-based endpoint: new subflows
>   were then refused, and the netns pinned. A fix for v5.12.
> 
> - Patch 5: close a subflow reset because of a bad mapping, not to keep
>   the connection without subflow, and blocked, for good. A fix for
>   v5.12.
> 
> - Patch 6: after an MP_FAIL, send the infinite mapping in a single
>   segment, not to stall the connection. A fix for v5.19.
> 
> - Patches 7-9: do not fall back to TCP while old data is in flight, and
>   stop resending data to a peer that fell back: when a middlebox removed
>   the MPTCP options, the stream could be silently corrupted, with data
>   delivered twice, or more. Fixes for v5.19, and for a fix introduced in
>   v6.12 and backported to v5.15.

TL;DR regarding Clashiko reviews: none of them are regressions caused by
the series. Some old bugs already in MPTCP tree that will come later and
an "incomplete fix" that can be addressed later on.

Cheers,
Matt
-- 
Sponsored by the NGI0 Core fund.

