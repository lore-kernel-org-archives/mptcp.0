Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796874667;
	b=Z4HWOxNiAkTE13QLPOCC8pwib4gFzZHmE0fALoMw0Fl9HRDayPa/qOX60Fi67sC1PlOr
	 8LA+hC55j7uOW3pnGgmnyVvLLrntboYW572/CWtR4OaoaUuCX3Rdzwp3YVrhb9D/uwlcX
	 Vth7LvOCK/+3PBX5bPX44i/7ejg1Zojt/+G9HDzjyw5jne3sw3yMw2XMqg/wzgacpUk73
	 Pv3bF9m7Nkk6KOEyQP/mAzmKwbABlg+PwRHV0xLSdCVlC/9qVP7azloDLYhlw6leAzOix
	 c9N7RyjjTc6DGbmjQMuPuJCgXWr1ZywXV27Xu8TqTHGGWKMfq68M4sdihTfFxgCfV3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796874667;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qlLx7+aulaBMCf0wnzRciIJxVUqDbet5MIo/BueEwcM=;
	b=Q6pd5Lu/Rfbe3sSUiVLsG2OlqD83sQO6P9yfzU9eUNGOFnjYsRdxCr4w2f8RUmDdJKGg
	 TWR3Gu2G51Hauhth2icB536UyWmfAYeKX0yNAf/+W5jXrpZBSS2YYvAiBOLifW+E/i3gT
	 bkL6bVsDd/cQjy3B3rfBdFTEogO4/5ix4udMXVTdTHBk4MK7ElLMiy3Ubwv103NyznEpH
	 W/htkNS8Yhraj+xcnLT2As7Fyg8wJbrVQbxcGcWaDMPMduvNZvjjp43wsXtl1BDvtp1bp
	 NGh8SH4FAt7C2HEL1prLk3QJcXVAyYhAQtfAckk71bMumQIbaoMDf2V8DyYGhjsIW9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iVKDDKIe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCF77606A31A
	for <mptcp@lists.linux.dev>; Thu, 10 Dec 2026 03:51:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iVKDDKIe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E8CB1F0092B;
	Thu, 10 Dec 2026 03:51:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796874667;
	bh=qlLx7+aulaBMCf0wnzRciIJxVUqDbet5MIo/BueEwcM=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=iVKDDKIe09lxBYGe9hEnnCOeBvlUf5L3qXIRRSS99fjwDMEPNhB5fKDb+3EVSfoAd
	 ayN9qnCq7imuh9u7Dc7WLhbBzMumkoevnMINX7Y07ivGcEKQHUjdfU8ufCH6tXG3Rk
	 lB+By9LpcWObV7yPX8L+qc+aPdcf4kjiDL5+/4IikaNG+jhRGpX3YE5T6bXFIxmn1p
	 GOHAPL7Vz6s7SNfOD2JrfFUvmVMnpg7kUCFb7OndEj9SWeBfIIIA6oJxxLh0zIUa0E
	 souPXlewODhC/QdTJTyOzFgZnbsCJMAxeRhZO1XXbofT8Le2CsEW14B10QpNqQbifR
	 b9v5N+UdmZH0A==
Message-ID: <sashiko-outbox-260112@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next v15 06/14] mptcp: add MSG_ZEROCOPY support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Geliang Tang" <geliang@kernel.org>, mptcp@lists.linux.dev
In-Reply-To: <b349c5c4fd4bf4906851056af4150601af995f39.1796872674.git.tanggeliang@kylinos.cn>
References: <cover.1796872674.git.tanggeliang@kylinos.cn>
 <b349c5c4fd4bf4906851056af4150601af995f39.1796872674.git.tanggeliang@kylinos.cn>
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
Date: Thu, 10 Dec 2026 03:51:07 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] mptcp: mptcp_sendmsg_zerocopy_iter() calls folio_put_refs()
  on slab folios
- [Medium] mptcp: 32-bit offset truncation in
  mptcp_sendmsg_zerocopy_iter()
- [Medium] mptcp: under-account zerocopy pinned pages in
  mptcp_sendmsg_zerocopy_iter()
- [Low] mptcp: KCSAN data race on ubuf_info_msgzc zerocopy bitfield
--

commit 2a3411f24718ce365aa6c6c2786e5267018043d7
Author: Geliang Tang <geliang@kernel.org>

mptcp: add MSG_ZEROCOPY support

This commit adds MSG_ZEROCOPY send support for MPTCP sockets by pinning user
pages into mptcp_data_frag entries with a shared ubuf_info reference and
attaching them to subflow skbs with skb_zcopy_set().

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index 5ad14dee5c8ec..e2f3058ae3889 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c

[ ... ]

> @@ -2115,28 +2163,133 @@ static void mptcp_rps_record_subflows(const stru=
ct mptcp_sock *msk)

[ ... ]

> +	while (left) {
> +		folio =3D page_folio(pages[i]);
> +		head =3D folio_page(folio, 0);
> +		run_start =3D i;
> +		run_off =3D off + (pages[i] - head) * PAGE_SIZE;

[ ... ]

> +		dfrag->data_len =3D chunk;
> +		dfrag->data_seq =3D msk->write_seq;
> +		dfrag->offset =3D run_off;
> +		dfrag->page =3D head;

[Severity: Medium]
Can rebasing to the folio head truncate dfrag->offset on 16 GiB hugetlb
folios?

When a buffer starts at or crosses a 4 GiB offset inside a 16 GiB hugetlb
folio (for example on arm64 with 64K pages), run_off exceeds 32 bits and is
silently truncated when stored in u32 dfrag->offset.  In addition,
mptcp_sendmsg_frag() narrows dfrag->offset + info->sent to a signed int.
MPTCP would then transmit bytes from the wrong slice of the folio without
returning an error.

Storing pages[run_start] in dfrag->page with dfrag->offset =3D off avoids t=
he
32-bit truncation, since get_page(), put_page(), and skb_fill_page_desc()
accept tail pages.

[ ... ]

> +		if (run_pages > 1)
> +			folio_put_refs(folio, run_pages - 1);

[Severity: Medium]
Can folio_put_refs() underflow a frozen slab folio's refcount when msg_iter
is an ITER_BVEC?

IORING_OP_SEND with IORING_RECVSEND_FIXED_BUF and MSG_ZEROCOPY can pass a
registered IO_REGBUF_F_KBUF buffer (such as a multi-page slab bio from a
ublk zero-copy server) as an ITER_BVEC to mptcp_sendmsg().

In __iov_iter_get_pages_alloc(), the ITER_BVEC path skips folio_get() when
folio_test_slab(folio) is true, leaving _refcount at 0.  folio_put_refs()
then underflows _refcount, causing bad_page() when SLUB frees the slab, and
the unpinned slab pages can be freed while still referenced on rtx_queue.

Multi-page large_kmalloc folios hit the opposite mismatch, since
__iov_iter_get_pages_alloc() takes references that put_page() in
dfrag_clear() skips.  Rejecting non-user-backed iterators or !sendpage_ok()
pages with -EFAULT to fall back to copy avoids both issues.

> +
> +		truesize =3D chunk + dfrag->overhead;
> +		sk_mem_charge(sk, dfrag->overhead);
> +		net_zcopy_get(ubuf);
> +		WRITE_ONCE(msk->write_seq, msk->write_seq + chunk);
> +		sk_wmem_queued_add(sk, truesize);

[Severity: Medium]
Does charging only chunk + dfrag->overhead to sk->sk_wmem_queued let an
MPTCP socket pin far more user pages than sk_sndbuf?

mptcp_sendmsg_frag() charges PAGE_ALIGN(offset_in_page(offset) + copy) to
ssk->sk_wmem_queued, so sub-page MSG_ZEROCOPY writes across distinct pages
saturate ssk->sk_sndbuf while mptcp_send_limit() keeps queueing dfrags at
57 bytes per 1-byte page.

A single socket can therefore pin ~72x sk_sndbuf of unswappable user pages
on rtx_queue (~18 MiB for a 256 KiB buffer).  Charging the spanned page size
plus dfrag->overhead to sk->sk_wmem_queued and reconciling it in
__mptcp_clean_una() and dfrag_clear() would align msk backpressure with ssk.

[ ... ]

> @@ -2244,6 +2414,11 @@ static int mptcp_sendmsg(struct sock *sk, struct m=
sghdr *msg, size_t len)
>  	}
> =20
>  out:
> +	if (ubuf) {
> +		if (!zc && copied)
> +			uarg_to_msgzc(ubuf)->zerocopy =3D 0;
> +		net_zcopy_put(ubuf);
> +	}
>  	release_sock(sk);
>  	return copied;

[Severity: Low]
Can this store to uarg_to_msgzc(ubuf)->zerocopy race with
msg_zerocopy_complete() when ubuf is reused from rtx_queue?

mptcp_sendmsg() reuses tail->ubuf via msg_zerocopy_realloc() while earlier
subflow skbs referencing the same ubuf may be completing in softirq without
holding msk's socket lock:

CPU0                              CPU1 (<softirq>)
mptcp_sendmsg()
  lock_sock(sk)
  msg_zerocopy_realloc(...)
  /* -EFAULT fallback, copies */
                                  skb_copy_ubufs()
                                    ...
                                    msg_zerocopy_complete(..., false)
  uarg_to_msgzc(ubuf)->zerocopy =3D 0
                                      uarg_zc->zerocopy =3D 0  <-- data race

Because struct ubuf_info_msgzc declares u16 zerocopy:1 as a plain bitfield,
both unmarked stores compile to non-atomic read-modify-write writes and
trigger a KCSAN data-race report under CONFIG_KCSAN=3Dy.  Changing it to a
non-bitfield u8 zerocopy and using WRITE_ONCE(..., 0) would avoid the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796872674.gi=
t.tanggeliang@kylinos.cn?part=3D6
