Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765431;
	b=S4xk8fWDQVwaMnGRzVo/lJ9/jl6K/2200f20o61D/rmrTdt6fZcqTa31Klvw3BtMvsWu
	 r7RbI+sAUE8cpDNkwNqc3mUAoV+csUePJADA54CS3xDL+RDVlc4ypOO5BkGFOHa3Gopoj
	 1vco2qy5d4qIvazoCQiP9tmz7VZl3WpQ46uw//YBgKh+q/WBxZVCA1vwH9cID+FAfMeB9
	 WlQvzrCxLe5/IG32z5yzkLmPLJ5RwLpPNkJxHvDd9PqqD2HlO53hcVlbliyzISIo5kO0k
	 QVxm88gjTH/xPA0UaYZW4QHQb317PudYQ0WmEzEVfp1kK6d1vD2RmdsdVcIuz4yvILA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765431;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=KzAuPx9pPrVcqhsWhPeLzQU8VZ0bY7j/t0DFm48Ttu8=;
	b=FvI9L09032aAvr8sB1+Ih7QU26rrstmVd6TSQ7ZTy4MT7TpfN8pAdd3Qfq0EBOB3PMi+
	 jmeEg9WswnnQVChgjdc0qr5RZQmfo07qbaCfPet7WtmriguPtAM7XtHlXolB2PbV2aCPL
	 vfVrMKmu8UhFVoi/EVqs6v7/MMmPoyCl5rMfgWhlpKqcBNrnKQHxiFUJqnEjjvtlNzv7O
	 qia7pwPIVgwC+Ms+qX8uJyExAf5IrxWg7BfOaXQgEcZv6HO6RUH4fZnvQ3NCs8UL4TMMT
	 H9iWlk//Sbx792upbkApwgeDHSqJUt3OFpmUK9x1hpgMVP3G9xzmhAHU95IjokcUx3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UnSFKy5N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C451606A693
	for <mptcp@lists.linux.dev>; Tue,  8 Dec 2026 21:30:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UnSFKy5N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7A091F00936;
	Tue,  8 Dec 2026 21:30:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796765430;
	bh=KzAuPx9pPrVcqhsWhPeLzQU8VZ0bY7j/t0DFm48Ttu8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=UnSFKy5NzyCO5JGDnXMHsNxHmIKWNZr1BAGBB9G9X3grxIKLr+zzGCzw+wRXH2TTK
	 BxfrGk59OFh2UvEr7CYqmtKgzY339M71bBQ20hTyvDXg+4Q9DC7ATbNmYq1uNWkGoT
	 Jc+j5KS5gpNwG9GabakChottBa2EIdvk1uo2kMnWqKe+rF4FDwBj3Rppp7PVebQwGz
	 CHRMrRzun8/M6FtY6+fpfmaWfqcmonbZwjOidAMp7MO8eLZDup28Lak9s3cYZ6DZm6
	 gN6QXOj6Qse4i6K8TT8ariAhw1AwHalWBGs5OvMpfs7M5LaRzpGIOaWJNqTy4ggcna
	 ijIMfmgurPoQw==
Subject: Re: [PATCH mptcp-next v31 4/6] mptcp: encapsulate CB DSN field access
 with helpers
From: netdev-bot+sashiko@kernel.org
To: geliang@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Tue, 08 Dec 2026 21:30:30 +0000
Message-ID: <179676543032.3145.16682213530172606744@kernel.org>
In-Reply-To: <16932b01d5cf70d225c15af5b82830372e66af41.1796629227.git.geliang@kernel.org>
References: <16932b01d5cf70d225c15af5b82830372e66af41.1796629227.git.geliang@kernel.org>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] Mixed helper and raw-field DSN reads after the helpers were added
  (baseline verdict: false positive, kept only because…
- [Low] The From and Signed-off-by addresses differ.

--

mptcp: encapsulate CB DSN field access with helpers

This patch adds the mptcp_map_seq() and mptcp_end_seq() helpers, which
read the start and end DSN from the MPTCP skb CB. It converts a number of
direct MPTCP_SKB_CB(skb)->map_seq and ->end_seq readers in protocol.c and
the mptcp_rcvbuf_grow tracepoint to the helpers. This prepares for a CB
layout change later in the series.

> Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>

[Severity: Low]
This isn't a bug, but the author address is geliang@kernel.org and the
only Signed-off-by uses tanggeliang@kylinos.cn. checkpatch.pl will warn
about this as FROM_SIGN_OFF_MISMATCH ("From:/Signed-off-by: email address
mismatch").

.mailmap maps both addresses to the same person, so the sign-off itself
is valid. The other patches in this series sign off as geliang@kernel.org,
though.

Could the Signed-off-by be changed to geliang@kernel.org? Adding a second
Signed-off-by that matches the author address would also work.

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index 4ef8cea07c764..feeddc7fdd4c9 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c
> @@ -167,7 +167,7 @@ static bool __mptcp_try_coalesce(struct sock *sk, struct sk_buff *to,
>  {
>  	int limit = READ_ONCE(sk->sk_rcvbuf);
>  
> -	if (MPTCP_SKB_CB(from)->map_seq != MPTCP_SKB_CB(to)->end_seq ||
> +	if (MPTCP_SKB_CB(from)->map_seq != mptcp_end_seq(to) ||

[Severity: Low]
This isn't a bug, but this comparison in __mptcp_try_coalesce() now
compares a raw MPTCP_SKB_CB(from)->map_seq read against the
mptcp_end_seq() helper.

A few other places in net/mptcp/protocol.c also read the raw fields
right next to the helpers on the same skb. In __mptcp_move_skb():

	u64 copy_len = MPTCP_SKB_CB(skb)->end_seq - MPTCP_SKB_CB(skb)->map_seq;
	...
	u64 dsn = mptcp_map_seq(skb);
	...
		copy_len = mptcp_end_seq(skb) - msk->ack_seq;
		MPTCP_SKB_CB(skb)->offset += msk->ack_seq -
					     MPTCP_SKB_CB(skb)->map_seq;

And in __mptcp_ofo_queue():

		end_seq = mptcp_end_seq(skb);
		...
			int delta = msk->ack_seq - MPTCP_SKB_CB(skb)->map_seq;

At this commit the helpers just return the fields, so nothing changes at
runtime. All of these sites are also reworked consistently later in the
series, in "mptcp: remove CB offset field" and "mptcp: sync mptcp skb cb
layout with tcp one". After those patches, the remaining u32 copy_len
computation is an intentional 32-bit length.

Would it help to convert these readers here as well? Alternatively, the
commit message could say which raw readers are left for later patches,
rather than just "where appropriate".

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796629227.git.geliang%40kernel.org
