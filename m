Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797491553;
	b=Fy8WZcHkn3/Zh4xKr3XD52MyInh4D75CuesH1TassaRKMjfdzncVNZQz43AI0Vw+A8rC
	 0Z4x1CufGcw1ZSnQ73y9TyYhtYPOU7SuH3AlrDJ9CGlsHPrNVeCkyj/ANU79v7/wolPrL
	 GVpS1JKzz1yKSqPvQU/ryk6PeSkuQ/ldrNuAFJ6wdGp6whBPwNJQYHPaPFFmIazBX4CJ9
	 63hUgISZx/Ece/zswGkncMujYMETrF5RWEcloPhcK7UfZ0OXggaV4/Op0UuY5zNAAFCHF
	 JCyvlhK1DdQbeZRgJQQmsVSg1kPdBz3FWccIFA92aFXWqHo3rZ/ipkgIP/VYzzJJeXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797491553;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=5QjV2DesiauPPDObEjK/yI9EUK/2VvZ4gpKNCbQNceM=;
	b=wevqhWgVFxnjo/Sh7s444LYy/a/Y5ZcMIT3Pm/oD8yI+U5nmqMmw4W5NZyEzfUnaqX3F
	 Rk/56H60GJAUhBrkKircXbiL3ZYcfRlIzAwnXB6E2pu9N9lyTG/yDvNb/L312j9a+aqRH
	 e4Veurp7lUP5zfShD3YleODWj/OGZrq+uZND5Obgbm++mbZvd1/bdum+uyQOK2JJEYTZU
	 JtwW40uPpX515nD4yel95wCT+63JD5VfOn6R6ZDeB6kfL8FYxGqYksEodJV45SiyFbQXl
	 jNjTLfaSsRnzuDq6ozfLcjxjPpLzeA5h2hUfcdkNCtiSPE2kCZfA1uUW6676UDKVS8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UqWVcOzU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03DE1606A31D
	for <mptcp@lists.linux.dev>; Thu, 17 Dec 2026 07:12:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UqWVcOzU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A1A11F00936;
	Thu, 17 Dec 2026 07:12:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797491552;
	bh=5QjV2DesiauPPDObEjK/yI9EUK/2VvZ4gpKNCbQNceM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=UqWVcOzUfrVUxUaiX4PwmrdNNaedTnRPzbAiG+6R2x4970SELzFU0wtYnRYHp0o06
	 McBUiWDGV8Y4mly9WChKDgBNSkkeVFHYd9+FeQ1BC7ol8ZKnMwRXKrwlq+spd3Q3SC
	 ghe0Lk6g0d/1J7uhTqDlGg5uY7dQZWaCrDlb75wp2vxN4j0EiqdE9TFFBKIzjYYfiv
	 nPa2IabRTaWI2OZRzAXtzRtq46ozSBX/g594JIzUPWOtdewD8dIcKNlyYFXGlJZ8Gg
	 PA5BhdvrSjozK4MV1VSmS4nb5cIYMKYvIQ2Xe1rhqDNnLrAddtkZrlghCh7K0KB3ju
	 wW8AT38s8c8ig==
Subject: Re: [PATCH mptcp-next v3 1/5] mptcp: no longer fully_established
 after a fallback
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, chenguang.zhao@linux.dev, gang.yan@linux.dev,
 kuba@kernel.org
Date: Thu, 17 Dec 2026 07:12:31 +0000
Message-ID: <179749155174.3145.3298592085082840496@kernel.org>
In-Reply-To: <20261215-mptcp-reset-mpj-early-v3-1-51bcb67cec7f@kernel.org>
References: <20261215-mptcp-reset-mpj-early-v3-1-51bcb67cec7f@kernel.org>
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

- [Low] In net/mptcp/protocol.c, __mptcp_try_fallback() now does
  WRITE_ONCE(msk->fully_established, false).

--

mptcp: no longer fully_established after a fallback

This commit clears msk->fully_established in __mptcp_try_fallback() when
a fallback is done. The goal is to let the PM and the MP_JOIN paths bail
out early on an msk that has fallen back.

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index 14fca55d46199..b5cac6ff5eaef 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c
> @@ -94,6 +94,7 @@ bool __mptcp_try_fallback(struct mptcp_sock *msk, int fb_mib)
>  		return false;
>  	}
>  
> +	WRITE_ONCE(msk->fully_established, false);
>  	msk->allow_subflows = false;
>  	set_bit(MPTCP_FALLBACK_DONE, &msk->flags);
>  	clear_bit(MPTCP_RTX_ENABLED, &msk->flags);

[Severity: Low]
The commit message calls this "just an optimisation to bail early in some
situations". Is that the whole story? A few changes here can be seen from
outside.

A fallback can still happen after the msk is fully established. With a
single subflow, allow_infinite_fallback is still true. The fallback can
then come from mptcp_dss_corruption(), from an MP_FAIL with an infinite
mapping, or from the missing DSS case in subflow_check_data_avail().

After that, mptcp_is_fully_established() returns false even though
sk_state is still TCP_ESTABLISHED.

Take an active MP_JOIN whose SYN-ACK arrives after the fallback.
mptcp_finish_join() now takes this branch:

	/* mptcp socket already closing? */
	if (!mptcp_is_fully_established(parent)) {
		MPTCP_INC_STATS(sock_net(parent), MPTCP_MIB_MPJOINNOTESTABLISHED);
		subflow->reset_reason = MPTCP_RST_EMPTCP;
		return false;

Before this patch, the join failed on the !msk->allow_subflows check. No
MIB counter was incremented and reset_reason kept its default value.

Now MPJoinNotEstablished is incremented and the peer gets MPTCP_RST_EMPTCP.
The "already closing?" comment no longer covers every case. The mib.h
description "MP_RST: JOIN on not-fully-established msk" doesn't either.

For a passive MP_JOIN, mptcp_can_accept_new_subflow() now fails in
subflow_syn_recv_sock():

	if (!mptcp_can_accept_new_subflow(owner)) {
		SUBFLOW_REQ_INC_STATS(req, MPTCP_MIB_JOINREJECTED);
		subflow_add_reset_reason(skb, MPTCP_RST_EPROHIBIT);
		goto dispose_child;
	}

Before, this check passed and the join failed later in
__mptcp_finish_join() with no counter. The mib.h description of
JOINREJECTED is "The PM rejected the JOIN request".

The later commit "mptcp: reject MP_JOIN earlier" adds MPJoinDisallowed at
SYN time, which covers most of this path. If the fallback happens between
the SYN and the third ACK, JOINREJECTED is still used.

For the userspace PM, __mptcp_subflow_connect() now returns -ENOTCONN to
the netlink caller straight away:

	/* The userspace PM sent the request too early? */
	if (!mptcp_is_fully_established(sk))
		goto err_out;

Before, it returned 0 and the join failed later. This comment no longer
covers every case either.

These look like improvements. Should the commit message mention the new
MIB increments, the change of RST reason on the active side, and the
errno change for the userspace PM?

Could the comments and MIB descriptions above also be updated? They are
still the same at the end of the series.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215-mptcp-reset-mpj-early-v3-0-51bcb67cec7f%40kernel.org
