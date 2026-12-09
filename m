Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800944;
	b=StIhP7xXUhsLOag+IuxYxgQyu7S315pdgmfY4pEkhbfzh4X0LKyvegCnykKpeG0Ghu35
	 6uMLztq3xYfi4fOlRL8zZD6orECVCjM+A4Ag04Pk8madMuplCPVBwaYZeq424H0lp+VO1
	 igiwlvyvGPoShdslc9XsgCkdl7yi5rN2kiHlCAizcqhZiLdZFcjQ2NgivZe5SSEIMkZiC
	 YNuHm0UJDgIJdlqXZu9qJTu6sLmZIqpYp/0sxmX4IBwi4q/b3ZhCzLCOGdGaOUSnZ4ai/
	 LyZ078EMJYd5sAS5dx7l8MA3MiagHTpme/SGpijlQBrJqUw9HJCdYOnu3Oe3bF3Ftlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800944;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WK9Bsx5P7Qe8N+kiFhZz+gffTSufQORiO2zbRaZBI4U=;
	b=akA8fRdTwfgcbQCKu2fWe98iuOK9NuYLTfJKfMq1gDiIgnCF/o7tgtQYMCel3N3JOn56
	 RiBHvBGXplcAUurgrAJ6M6wnRHA2Ox5LufPOm1duleOXBLONGo0vVo+JfVuLCD+5ZO5fk
	 NxLWPqAHQNL59eLiD3XzINiRgiGqR5skKwuhfRgQTRQ5LePC9xeINXMiKAuG0a9G+pSuy
	 RkeiFwINBau22vff4S2m7+4+CNZvmEC5cEcUTsnMRYXUFiFjs+ZVTP8Oxq4y/a+uaKLWL
	 2sMnDDjwJzl2l7J5hBsgzOqD9aiqIm/XAzhMAECeU0GLVn0Lu4UVNvcwo0cHB+QSdfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cR8vBRnB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A96D5606A32F
	for <mptcp@lists.linux.dev>; Wed,  9 Dec 2026 07:22:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cR8vBRnB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72CBE1F00A04;
	Wed,  9 Dec 2026 07:22:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796800944;
	bh=WK9Bsx5P7Qe8N+kiFhZz+gffTSufQORiO2zbRaZBI4U=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=cR8vBRnBPzqSIxQLkZi5h38KUgqm8UQnr5XNngmo6AO2cHogS0W2nJAfU+NUmQP+1
	 /POXqRKv6PvIuVYS8iIOVsVHmcoBffI8RBEzWp3yLa8vpsPZ8stT8hmGy/7/y2y9mK
	 tyBkHH9xZR/fKlxNjsvv4MCt0X6LaoMjvj69yUe2n3a5XXL2go0zti/1mdasD82sml
	 GT0dvS6dRY4O82iQz6I9maduciY1CniGy4EjfYWi7oZg8MZ0/8fiqghDYmlwNUYdPp
	 /3SoLsYxalGI5qly6flU7uwthcU4MUfEbSSR0P27JjcSLj2eBxnvns9XNjHhbdvVre
	 W7rlXdzOW3rHg==
Message-ID: <sashiko-outbox-258217@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next v13 05/10] mptcp: add MSG_ZEROCOPY support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Geliang Tang" <geliang@kernel.org>, mptcp@lists.linux.dev
In-Reply-To: <9e42b2ab3e5f10a599bd72f1f408e211142d9f98.1796798997.git.tanggeliang@kylinos.cn>
References: <cover.1796798997.git.tanggeliang@kylinos.cn>
 <9e42b2ab3e5f10a599bd72f1f408e211142d9f98.1796798997.git.tanggeliang@kylinos.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 07:22:24 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] mptcp: unscheduled sk_mem_charge() on SG change in
  mptcp_sendmsg_frag()
- [Medium] mptcp: race and premature clear of uarg->zerocopy in
  mptcp_sendmsg_frag()
- [Medium] mptcp: double-accounting of zerocopy user pages to
  tcp_memory_allocated
- [Medium] mptcp: mptcp_sendmsg() skips ubuf reuse in
  msg_zerocopy_realloc()
- [Medium] mptcp: per-page GUP, slab alloc, and no THP coalescing in
  MSG_ZEROCOPY
--

commit af44cdd92e8c79a5c91a4920b8ea7b6477817a32
Author: Geliang Tang <geliang@kernel.org>

mptcp: add MSG_ZEROCOPY support

This commit adds MSG_ZEROCOPY support to MPTCP sockets by pinning user
pages into mptcp_data_frag entries with a shared ubuf_info reference and
attaching them to subflow skbs via skb_zcopy_set().

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index 69b6328b4ac2a..bffa13c25747d 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c

[ ... ]

> @@ -1573,26 +1590,42 @@ static int mptcp_sendmsg_frag(struct sock *sk, st=
ruct sock *ssk,
> =20
>  	copy =3D min_t(size_t, copy, info->limit - info->sent);
> =20
> -	/* like TCP, allow some progress up to tcp_wmem[0] */
> -	avail =3D tcp_wmem_schedule(ssk, copy);
> -	if (avail <=3D 0) {
> -		tcp_remove_empty_skb(ssk);
> -		return -ENOMEM;
> +	zc =3D dfrag->ubuf && (ssk->sk_route_caps & NETIF_F_SG);
> +	if (!zc) {
> +		if (dfrag->ubuf)
> +			uarg_to_msgzc(dfrag->ubuf)->zerocopy =3D 0;
> +
> +		/* like TCP, allow some progress up to tcp_wmem[0] */
> +		avail =3D tcp_wmem_schedule(ssk, copy);
> +		if (avail <=3D 0) {
> +			tcp_remove_empty_skb(ssk);
> +			return -ENOMEM;
> +		}
> +		copy =3D avail;
>  	}

[Severity: Medium]
Can clearing uarg->zerocopy here race with msg_zerocopy_complete() on
another subflow?

A single struct ubuf_info_msgzc is shared across all dfrags and subflows
of a sendmsg() call, and its zerocopy field is a non-atomic 1-bit
bitfield.  When an earlier skb completes on an SG-capable subflow without
holding the socket lock, msg_zerocopy_complete() performs a non-atomic
read-modify-write on the same bitfield:

CPU0 (subflow 2, no SG)         CPU1 (subflow 1, TX completion)
mptcp_sendmsg_frag()            skb_zcopy_clear(skb, true)
                                  msg_zerocopy_complete(..., true)
                                    tmp =3D uarg_zc->zerocopy  // 1
  uarg_zc->zerocopy =3D 0
                                    uarg_zc->zerocopy =3D tmp & 1
                                      <-- clear lost (data race)

This is a data race that can lose the SO_EE_CODE_ZEROCOPY_COPIED flag.

Also, zerocopy is cleared before tcp_wmem_schedule() succeeds; if
tcp_wmem_schedule() returns <=3D 0 and no bytes are queued on this non-SG
subflow, SO_EE_CODE_ZEROCOPY_COPIED is still forced even if the dfrag is
later sent zero-copy on an SG-capable subflow.

>  	if (can_coalesce) {
>  		skb_frag_size_add(&skb_shinfo(skb)->frags[i - 1], copy);
>  	} else {
>  		get_page(dfrag->page);
>  		skb_fill_page_desc(skb, i, dfrag->page, offset, copy);
> +
> +		if (dfrag->ubuf && !skb_zcopy(skb)) {
> +			skb_zcopy_set(skb, dfrag->ubuf, NULL);
> +			if (zc)
> +				skb_shinfo(skb)->flags |=3D SKBFL_PURE_ZEROCOPY;
> +		}
>  	}
> =20
> +	zc =3D skb_zcopy_pure(skb);
> +
>  	skb->len +=3D copy;
>  	skb->data_len +=3D copy;
> -	skb->truesize +=3D copy;
> -	sk_wmem_queued_add(ssk, copy);
> -	sk_mem_charge(ssk, copy);
> +	truesize =3D (!can_coalesce && zc) ? PAGE_SIZE : copy;
> +	skb->truesize +=3D truesize;
> +	sk_wmem_queued_add(ssk, truesize);
> +	if (!zc)
> +		sk_mem_charge(ssk, copy);

[Severity: Medium]
Can this call sk_mem_charge() without a matching tcp_wmem_schedule() when
ssk->sk_route_caps changes while a tail skb is reused?

If a zerocopy skb is queued while NETIF_F_SG is clear (for example after
inet_sk_rebuild_header() clears sk_route_caps), SKBFL_PURE_ZEROCOPY is not
set.  If a route refresh later restores NETIF_F_SG and the next chunk with
the same dfrag->ubuf reuses that skb, zc is true above so
tcp_wmem_schedule() is skipped, yet skb_zcopy_pure(skb) is still false
here so sk_mem_charge() runs anyway.  This drives ssk->sk_forward_alloc
negative and can cause subsequent send scheduling under memory pressure to
fail prematurely.

In the reverse transition (losing NETIF_F_SG while reusing a
SKBFL_PURE_ZEROCOPY skb), tcp_wmem_schedule() runs unnecessarily while
sk_mem_charge() is skipped.  Gating tcp_wmem_schedule() on
!skb_zcopy_pure(skb) as tcp_sendmsg_locked() does, or refusing reuse when
skb_zcopy_pure(skb) disagrees with NETIF_F_SG, would keep both in sync.

[ ... ]

> +static ssize_t mptcp_sendmsg_zerocopy_iter(struct sock *sk, struct msghd=
r *msg,
> +					   struct ubuf_info *ubuf,
> +					   u32 copy_limit)
> +{
> +	struct mptcp_sock *msk =3D mptcp_sk(sk);
> +	struct mptcp_data_frag *dfrag;
> +	struct page *pages[1] =3D {};
> +	size_t pg_off =3D 0;
> +	ssize_t pg_len;
> +	int truesize;
> +
> +	pg_len =3D iov_iter_get_pages2(&msg->msg_iter, pages,
> +				     copy_limit, 1, &pg_off);
> +	if (pg_len <=3D 0) {
> +		if (pages[0])
> +			put_page(pages[0]);
> +		return pg_len ?: -EFAULT;
> +	}
> +
> +	if (pg_len > U16_MAX) {
> +		iov_iter_revert(&msg->msg_iter, pg_len - U16_MAX);
> +		pg_len =3D U16_MAX;
> +	}
> +
> +	dfrag =3D kzalloc_obj(*dfrag, GFP_KERNEL_ACCOUNT);

[Severity: Medium]
Won't pinning and allocating one page at a time defeat much of the CPU
savings of MSG_ZEROCOPY?

Calling iov_iter_get_pages2() with maxpages set to 1 forces a separate
get_user_pages_fast() page-table walk for every 4 KiB page, along with a
per-page GFP_KERNEL_ACCOUNT slab allocation/free and a cross-CPU
ubuf->refcnt atomic pair per page.  For a 64 KiB write on a 4 KiB-page
system that is 16 GUP walks, 16 slab alloc/free cycles, and 32 ubuf
refcount atomics, whereas zerocopy_fill_skb_from_iter() batches up to
MAX_SKB_FRAGS pages per GUP walk.

In addition, because dfrag->page stores the raw subpage and
mptcp_sendmsg_frag() passes it directly to __skb_can_coalesce_netmem(),
adjacent 4 KiB subpages of a THP or large folio never coalesce into a
single skb_frag_t.  Normalizing to compound_head(dfrag->page) in
mptcp_sendmsg_frag() and batching iov_iter_get_pages2() would avoid both
the per-page GUP overhead and fragmented TSO skbs.

[ ... ]

> +	truesize =3D PAGE_SIZE + dfrag->overhead;
> +	if (!sk_wmem_schedule(sk, truesize)) {
> +		kfree(dfrag);
> +		iov_iter_revert(&msg->msg_iter, pg_len);
> +		put_page(pages[0]);
> +		return -ENOMEM;
> +	}
> +
> +	sk_mem_charge(sk, truesize);

[Severity: Medium]
Does charging PAGE_SIZE here double-account pinned user pages to global
tcp_memory_allocated?

Although mptcp_sendmsg_frag() skips sk_mem_charge() on the subflow for
SKBFL_PURE_ZEROCOPY skbs, mptcp_prot shares tcp_memory_allocated,
tcp_memory_pressure, and sysctl_tcp_mem with all TCP sockets on the host.
Charging PAGE_SIZE per dfrag in sk_wmem_schedule() and sk_mem_charge()
(and twice PAGE_SIZE per 64 KiB page when split across two dfrags)
defeats commit 9b65b17db723 ("net: avoid double accounting for pure
zerocopy skbs") and can trigger premature host-wide tcp_memory_pressure
and inflated cgroup2 sock memory accounting.

Only dfrag->overhead needs kernel socket memory charging, while
PAGE_SIZE + dfrag->overhead can still be accounted in sk_wmem_queued for
sk_sndbuf pacing.

[ ... ]

> +	if ((msg->msg_flags & MSG_ZEROCOPY) && len) {
> +		ubuf =3D msg_zerocopy_realloc(sk, len, NULL, false);
> +		if (!ubuf) {
> +			ret =3D -ENOBUFS;
> +			goto do_error;
> +		}
> +		zc =3D true;
> +	}

[Severity: Medium]
Does passing NULL to msg_zerocopy_realloc() prevent TSO/GSO coalescing
across consecutive MSG_ZEROCOPY writes?

Passing NULL allocates a fresh ubuf_info_msgzc and notification skb on
every sendmsg() call.  Because mptcp_sendmsg_frag() calls tcp_mark_push()
and allocates a new subflow skb whenever skb_zcopy(skb) !=3D dfrag->ubuf,
consecutive writes smaller than size_goal (or with TCP_CORK) can never
coalesce into the tail subflow skb.

Passing the tail dfrag's ubuf from msk->rtx_queue (like
tcp_sendmsg_locked() passes skb_zcopy(skb)) would allow coalescing and
amortize notification allocations, and is safe under lock_sock(sk) since
__mptcp_data_acked() defers __mptcp_clean_una() while
sock_owned_by_user(sk) is true.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796798997.gi=
t.tanggeliang@kylinos.cn?part=3D5
