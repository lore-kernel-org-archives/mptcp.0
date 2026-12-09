Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810961;
	b=BdHCxsjB2hpWpOjHf4ldquLHglQuWyPFYJzgtXqtiGDOCto/P2reRqrR6pJAmuh10UVd
	 /7+PCP118c4mhJwbCx5XIRp3zvEF7TS0YG5fiBA9k+67a5/+rwXviJ7jezmG6nKw3Y7EA
	 pvHRYtSMqdbNl9DeGCVTssNFgFAzI4+enI4aPXnKk9twFaHY3hcCmldABuM7hYGVZwulr
	 nWThSMZ6+PjWm7LzNvWKyZNo5SBysM5VX8kyoAhOyYf4ROU33VHoVHF5Mg7UHlCTojaRF
	 v2lw/wa6k5pIVDH/kT78U6AuZUdKQqr+SOg0ItjFVC9c3I01hOXajz5ihe2l8QUWicA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810961;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MnkwNbmocftv0sCuN8WKL2cf/8mR/SK2SUZlqMiDpf0=;
	b=cuapZ6sg+n42dLaWJNKaWJmDqZbZerf7BAP2qXkHlvAwJ7D+Loa+5BSwEvcmk0O3pAut
	 cgrtdIefdKnyoQNS+wYFx9BqU4uXgzexvagPr5TBWglwNhAUt/hLZpwKdPGXOgxGlERjs
	 1Ea87XwrVRVeAVE3Oa+h17kkR7VE2/HDRAmbTqFkbyD8VrA1zdT3vwjFngBW6hYxfesnn
	 jd+FxUGCShtCM3q38h3iw06FwU113qvuDonVhGafPhyx2KoRp5FP4LeNUPbqP79ilF5Rr
	 Eg1wcQSSctlqfzVfGuJ7843jL4zPUCXBbCPiVsQfukvBH9TCF5lkp9SAKdrPMh+bl/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iINxkeee;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 281E9606A31D
	for <mptcp@lists.linux.dev>; Wed,  9 Dec 2026 10:09:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iINxkeee
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4A041F00936;
	Wed,  9 Dec 2026 10:09:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796810961;
	bh=MnkwNbmocftv0sCuN8WKL2cf/8mR/SK2SUZlqMiDpf0=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=iINxkeeeSxleFVnyKcu6RAOQK/BKIgNVSl8Bf9LRpcUwoD8w9pkTpiWczGS91GwCm
	 RIuula/5vntAkNUDb58HdpN1zopXDzFEUZWA92JttBNCFAiWKLSf7wvzfRmNpATJCe
	 qBZQwrUrzsHwr0fnRynJagn5M5ZXReMQuUXnlIJvviKpqSJA/5RqY4cGUP/cztal+o
	 PJTQ8xF76jpKuoN1nngaRBfMmcM5cNBruuVbzpCx/kt1ypi9C1COrgjNxaKYjLugcb
	 K7veQ9f5yZcU4LiFFRrUdrC+mjp5uZroB2BAoOzGQzw3eSD1i58QpMqC6upRb02jvz
	 BiRmprUFpAvkw==
Message-ID: <sashiko-outbox-258472@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next v14 06/11] mptcp: add MSG_ZEROCOPY support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Geliang Tang" <geliang@kernel.org>, mptcp@lists.linux.dev
In-Reply-To: <e60cea1705960ce608d465ec60340e3e367876a3.1796808587.git.tanggeliang@kylinos.cn>
References: <cover.1796808587.git.tanggeliang@kylinos.cn>
 <e60cea1705960ce608d465ec60340e3e367876a3.1796808587.git.tanggeliang@kylinos.cn>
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
Date: Wed, 09 Dec 2026 10:09:20 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Critical] mptcp: mptcp_sendmsg_frag() undercharges truesize for
  multi-page zc frags
- [Medium] mptcp: failed sendmsg() clears zerocopy flag on reused tail
  ubuf
- [Medium] mptcp: raw GUP errors bypass copy fallback in
  mptcp_sendmsg_zerocopy_iter()
- [Medium] mptcp: mptcp_pending_tail() defeats ubuf reuse and skb
  coalescing in mptcp_sendmsg()
- [Medium] mptcp: data race on uarg_zc->zerocopy in mptcp_sendmsg()
--

commit bc2fe5abc0c6ca014dbc85736a741e3a0db671b2
Author: Geliang Tang <geliang@kernel.org>

mptcp: add MSG_ZEROCOPY support

This commit adds MSG_ZEROCOPY support for MPTCP sockets by pinning user
pages into mptcp_data_frag entries with a ubuf_info reference and
propagating zerocopy state to subflow skbs.  It also adds zerocopy memory
accounting, ubuf reuse across sends, and copy fallback for fastopen and
page-pinning failures.

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index 5ad14dee5c8ec..3f0566d1eb0f8 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c

[ ... ]

> @@ -1573,26 +1597,38 @@ static int mptcp_sendmsg_frag(struct sock *sk, st=
ruct sock *ssk,

[ ... ]

> +	zc =3D skb_zcopy_pure(skb);
> +	truesize =3D (!can_coalesce && zc) ? PAGE_SIZE : copy;
> +
>  	skb->len +=3D copy;
>  	skb->data_len +=3D copy;
> -	skb->truesize +=3D copy;
> -	sk_wmem_queued_add(ssk, copy);
> -	sk_mem_charge(ssk, copy);
> +	skb->truesize +=3D truesize;
> +	sk_wmem_queued_add(ssk, truesize);

[Severity: Critical]
Can this undercharge skb->truesize and ssk->sk_wmem_queued when a dfrag
spans multiple pages?

mptcp_sendmsg_zerocopy_iter() merges contiguous subpages of a multi-page
folio into a single dfrag with data_len up to MAX_SKB_FRAGS * PAGE_SIZE.
On a TSO-capable subflow with NETIF_F_SG, copy can be up to
MPTCP_MAX_GSO_SIZE while truesize only adds PAGE_SIZE, leaving
skb->truesize smaller than skb->len.

When TCP splits the skb in tso_fragment() or trims it on a partial ACK in
tcp_trim_head(), subtracting the split or trimmed byte count underflows
unsigned skb->truesize to ~4 GiB.  __tcp_transmit_skb() then passes that
wrapped value to refcount_add(skb->truesize, &sk->sk_wmem_alloc), firing
refcount_warn_saturate(REFCOUNT_ADD_OVF) and leaking the subflow sock;
driving ssk->sk_wmem_queued negative can also wrap burst + wmem to zero in
mptcp_subflow_get_send().

Should truesize account for all spanned pages, such as
PAGE_ALIGN(offset_in_page(offset) + copy), so it is never less than copy?

[ ... ]

> @@ -2115,26 +2151,133 @@ static void mptcp_rps_record_subflows(const stru=
ct mptcp_sock *msk)
>  	}
>  }
> =20
> +static ssize_t mptcp_sendmsg_zerocopy_iter(struct sock *sk, struct msghd=
r *msg,
> +					   struct ubuf_info *ubuf,
> +					   u32 copy_limit)
> +{

[ ... ]

> +	pg_len =3D iov_iter_get_pages2(&msg->msg_iter, pages,
> +				     copy_limit, MAX_SKB_FRAGS, &pg_off);
> +	if (pg_len <=3D 0) {
> +		if (pages[0])
> +			put_page(pages[0]);
> +		return pg_len ?: -EFAULT;
> +	}

[Severity: Medium]
Should negative returns from iov_iter_get_pages2() be normalized to
-EFAULT here?

iov_iter_get_pages2() propagates raw get_user_pages_fast() errors such as
-EEXIST from follow_pfn_pte() for readable VM_MIXEDMAP mappings without a
backing struct page.  Because mptcp_sendmsg() only falls back to copying
when ret =3D=3D -EFAULT, those calls fail and return -EEXIST to userspace
instead of falling back to copy, unlike TCP's zerocopy_fill_skb_from_iter().

[ ... ]

> +	if ((msg->msg_flags & MSG_ZEROCOPY) && len) {
> +		tail =3D mptcp_pending_tail(sk);
> +		ubuf =3D msg_zerocopy_realloc(sk, len, tail ? tail->ubuf : NULL,
> +					    false);
> +		if (!ubuf) {
> +			ret =3D -ENOBUFS;
> +			goto do_error;
> +		}
> +		zc =3D true;
> +	}

[Severity: Medium]
Does mptcp_pending_tail() prevent consecutive sendmsg() calls from reusing
the tail ubuf and coalescing into the tail subflow skb?

At the end of mptcp_sendmsg(), __mptcp_push_pending() ->
__subflow_push_pending() clears msk->first_pending to NULL as soon as
queued dfrags are appended to the subflow write queue, even if the tail
subflow skb is still unsent (for example under MSG_MORE or TCP_CORK).
Because mptcp_pending_tail() returns NULL whenever !msk->first_pending,
the next sendmsg() allocates a new ubuf_info and mptcp_sendmsg_frag() then
forces tcp_mark_push() and a new skb allocation instead of coalescing.

Inspecting list_last_entry_or_null(&msk->rtx_queue, struct mptcp_data_frag,
list) under lock_sock(sk) would match TCP's tcp_write_queue_tail() lookup.

>  	if (unlikely(inet_test_bit(DEFER_CONNECT, sk) ||
>  		     msg->msg_flags & MSG_FASTOPEN)) {
>  		int copied_syn =3D 0;
> =20
> +		if (zc) {
> +			uarg_to_msgzc(ubuf)->zerocopy =3D 0;
> +			zc =3D false;
> +		}
> +
>  		ret =3D mptcp_sendmsg_fastopen(sk, msg, len, &copied_syn);

[Severity: Medium]
Can a failed sendmsg() taint a reused tail ubuf with
SO_EE_CODE_ZEROCOPY_COPIED?

If ubuf was reused from an earlier pending dfrag and
mptcp_sendmsg_fastopen() fails with copied =3D=3D 0 (for example MSG_FASTOP=
EN
on an established socket returning -EINVAL), do_error calls
net_zcopy_put_abort(), which decrements sk_zckey and uarg_zc->len without
restoring uarg_zc->zerocopy.  The earlier pure-zerocopy send then
spuriously receives SO_EE_CODE_ZEROCOPY_COPIED.

The -EFAULT fallback path below has the same issue if
do_copy_data_nocache() also fails with copied =3D=3D 0.  Deferring clearing
zerocopy until a fallback copy succeeds, or not reusing tail->ubuf on
fallback paths, would avoid tainting the earlier send.

[ ... ]

> @@ -2169,6 +2312,24 @@ static int mptcp_sendmsg(struct sock *sk, struct m=
sghdr *msg, size_t len)
>  		if (!copy_limit)
>  			goto wait_for_memory;
> =20
> +		if (zc) {
> +			ret =3D mptcp_sendmsg_zerocopy_iter(sk, msg, ubuf,
> +							  copy_limit);
> +			if (ret =3D=3D -EAGAIN || ret =3D=3D -ENOMEM)
> +				goto wait_for_memory;
> +			if (ret =3D=3D -EFAULT) {
> +				if (copied)
> +					goto do_error;
> +				uarg_to_msgzc(ubuf)->zerocopy =3D 0;
> +				zc =3D false;
> +			} else if (ret < 0) {
> +				goto do_error;
> +			} else {
> +				copied +=3D ret;
> +				continue;
> +			}
> +		}

[Severity: Medium]
Can clearing uarg_to_msgzc(ubuf)->zerocopy here race with
msg_zerocopy_complete() on an in-flight subflow skb?

When ubuf is reused from a pending dfrag, an earlier subflow skb
referencing the same ubuf may already be in flight and complete on another
CPU without holding msk's socket lock.  If the current send hits this
-EFAULT fallback (for example with a readable VM_PFNMAP mapping) or the
MSG_FASTOPEN path above, the write races with msg_zerocopy_complete():

CPU0 (mptcp_sendmsg, msk lock)    CPU1 (subflow ACK / TX completion)
ubuf =3D msg_zerocopy_realloc(...)
  (reuses tail->ubuf, zerocopy=3D1)
                                  msg_zerocopy_complete(..., true)
                                    tmp =3D uarg_zc->zerocopy  // reads 1
uarg_to_msgzc(ubuf)->zerocopy =3D 0
                                    uarg_zc->zerocopy =3D tmp & 1
                                      <-- overwrites 0 back to 1

Because msg_zerocopy_complete() performs a non-atomic read-modify-write
(uarg_zc->zerocopy =3D uarg_zc->zerocopy & success), the store of 0 can be
lost and __msg_zerocopy_callback() will omit SO_EE_CODE_ZEROCOPY_COPIED
even though data was copied.  Avoiding tail->ubuf reuse on fallback paths,
or only clearing zerocopy in msg_zerocopy_complete() when !success on a
non-bitfield field, would prevent the lost update.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796808587.gi=
t.tanggeliang@kylinos.cn?part=3D6
