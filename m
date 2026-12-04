Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796343768;
	b=xxJuOQAKKsWr/vwOZR6xjU3uvQLqgZ1ll+h+zRfaMi/SVnc1JuQ6C12iCjMB2VhGzdZs
	 eSxpPtf9ektMmhLLUeN0b7FHRYRHRMLbUyYyd5io30xEHKZUlAumjLQkoi3EL0TFl2Fpk
	 S5YK3e5+MRwtK8Zt7N2DxOyUPIsIdzXicGbhhpkGbVDvt3MBWJoHcsnwPjfEoMqTxEzNZ
	 QSwGIf0GHkyneWOsWOps61W5r1QdqTcfmhS1b2+IlRATlI3Tr2vv7a7byu6l9ERJLCgH4
	 UtG8ygazVZPMiS63uMGgFK2CE1xqF5P1DYG7C9Hzt9ctkoCkehl+tm8cmqUCDNGeScA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796343768;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=lFg2x+Lu9MSvsou2V1I/Q+vgeCoOqJH6PyPUQ1iw8HM=;
	b=rE3wKjEF4LIRRicwTdFRR6aFO7ldm9cYnPGfpZmQZqhSlVaDmxsuNIV4eUQy1NYwsXTW
	 kAXMPFRbwIGD4nT5L5jMoC+B97nIsloO3oFKdvVaoXPZLgpl3jWMqFcmpqD/JLJ6zTcif
	 NRjrrHbNmqEAJ/Bgjpksx4FO0OYURyyngqx8EP4S24v3A9v0ZrkZwbQqQ/aAU8zdxDSAv
	 yUWfKQg7JrOrnoR9AAB9WIWZ/heVG+vc9pjUCRyrT6oyYpokKf5Y5hX1q1ereq9OsJPW1
	 sdsUcdfNJKIE2jrbRepi8P13bbiV+NDZhIRg0yv3cN91u0+OagA+vz9kTy3ldlEtZoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IsSBLvEn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F011606A322
	for <mptcp@lists.linux.dev>; Fri,  4 Dec 2026 00:22:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IsSBLvEn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9299C1F00935;
	Fri,  4 Dec 2026 00:22:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796343767;
	bh=lFg2x+Lu9MSvsou2V1I/Q+vgeCoOqJH6PyPUQ1iw8HM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=IsSBLvEnFFdjbcV4o4/Ebl9iL1XkuiiVH6/B4e6lXuv+Ywhmj3wEeiakB3OtCr14i
	 bWEEN0d3I+TdrE1g7Fv+LFCfLCQSLDjQzmaF4nwDXi33QKmT4KhR9NV+H2n3htTqaK
	 VT9qus/cG39M4YYk5VWIaQXrpYxQOimIU/niY49FuhnhsvEJYlDQkLK1YI/5Ah9rOa
	 s3P4eukpgCI3KFSYD4xYxSbwaXKgVFsHbhmODFxa+M1XQ1OHlfIX2zCDXvv/Q+AU9A
	 To4wCwQWvvd/8jFd/IfHh6QtJWsh4Gef5nWpmaprHH+wzyGUD/o9tIh8o1LXmJ6/xB
	 Ts8gjUCNDQy6Q==
Subject:
 Re: [PATCH mptcp-next v30 9/9] mptcp: sync mptcp skb cb layout with tcp one
From: netdev-bot+sashiko@kernel.org
To: geliang@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Fri, 04 Dec 2026 00:22:47 +0000
Message-ID: <179634376714.3143.4355098664501658455@kernel.org>
In-Reply-To: <50bf243fb026958b30ad51d9ddb987aa58416c4f.1796202728.git.tanggeliang@kylinos.cn>
References: <50bf243fb026958b30ad51d9ddb987aa58416c4f.1796202728.git.tanggeliang@kylinos.cn>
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

- [Low] Part of the commit message does not match the code.

--

mptcp: sync mptcp skb cb layout with tcp one

This commit changes struct mptcp_skb_cb so that map_seq, end_seq and flags
sit at the same offsets as the matching tcp_skb_cb fields. map_seq and
end_seq become u32, and a new map_seq64 field holds the full 64-bit DSN.
Most receive path sequence comparisons now use the 32-bit before()/after()
helpers, and a build time check verifies the layout.

> The receive path now uses 32-bit before()/after() helpers for most sequence
> comparisons, while map_seq64 is used for window validation and coalescing
> checks. __mptcp_try_coalesce() gains a map_seq64 contiguity check to ensure
> skbs are truly adjacent in the 64-bit DSN space.

[Severity: Low]
Is this description accurate? Before this patch, __mptcp_try_coalesce()
already tested contiguity against mptcp_end_dsn(to), and map_seq was a u64
at that point:

    -	if (MPTCP_SKB_CB(from)->map_seq != mptcp_end_dsn(to) ||
    +	if (MPTCP_SKB_CB(from)->map_seq64 != mptcp_end_dsn(to) ||

That looks like a field rename rather than a new check. The 64-bit
contiguity test is the same as before.

The message also presents the move from before64()/after64() to 32-bit
before()/after() as part of the layout change. In mptcp_prune_ofo_queue(),
mptcp_data_queue_ofo() and __mptcp_ofo_queue(), mptcp_dsn() and
mptcp_end_dsn() still return full u64 values built from map_seq64. Each
comparison then casts them down to u32, for example:

    mptcp_prune_ofo_queue():
        if (after((u32)mptcp_dsn(in_skb), (u32)mptcp_dsn(skb)))

    mptcp_data_queue_ofo():
        seq = (u32)mptcp_dsn(skb);
        ...
        if (before(seq, (u32)mptcp_dsn(skb1))) {

    __mptcp_ofo_queue():
        ack_seq = msk->ack_seq;
        ...
        if (after((u32)mptcp_dsn(skb), ack_seq))

These comparisons only give the same answers as the 64-bit ones while the
OFO and ack_seq distances stay below 2^31. That bound seems to hold today:
the window check in mptcp_data_queue_ofo() is still done in 64 bits, and
__mptcp_ofo_queue() runs after every move batch from both
move_skbs_to_msk() and __mptcp_move_skbs().

The message explains why the 32-bit form is safe, but the layout change
doesn't appear to need it. Could the commit message say why these
comparisons were switched to 32 bits? Could it also describe the
__mptcp_try_coalesce() change as a rename of the existing check rather than
a new one?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796202728.git.tanggeliang%40kylinos.cn
