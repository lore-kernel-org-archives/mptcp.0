Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810598;
	b=0tserJPVI0wZjO9kSij6FXaoDc+I45NfIwMFn7Pc5ASErzDKQleCUpkya3dN305fO0P7
	 bZtPwL1tHuPtMZicG+nVWKZqavcJufl8yMWai8KnXTyEd8Xik6WIOz18hATgj9i/I30MS
	 iOQdv3AOmRFCMfe13qBz4xYyRUjypZOb5up6GY77aoUFpysMjsa6SGYMVjQHEUGq0oIYm
	 mHvBL451XErgsKOXgPl8Ulo4YEQ5m5uTUrl1RibfZtbTSJLGVKSRpAaF30BPgDpW0yy5W
	 hmnZfj78eV/uxElXSMIoqGUngcr8IHW6Z2m4Tfv+G3G3LFjuc5eOylYcdLUzY1sU82g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810598;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SXvkrnoiW9QX2bMdOd8hW5yKNtS+M1O/KzGcFK7nMLw=;
	b=y2g61kBJP5PbIoY0xBkRllbhfJ3HxUmGya7NHEKmESZJuZAGhzk6pMfAZYMIiJsFbwz6
	 4uDb19GRWbECF/2pko0evlJk9E9vVRwDD5+mAAr0Re4xJ3OJjXG/6jFwl4Eb2uV5vg/kB
	 /ypVGQMvfrQ5KGN/YZouSmTRPyv2ufeo3rM8GzsBypb2CmDq+qa8IfC1Wu4RqxglYghRK
	 fvvxhrEAayr6kMo478VTa8HIHputsEIhq0DITJFDx8G4InYcB5x91Drb/G1n0zcw8VmIr
	 LI8+1WakQjj7sZDS4e96zKzdlKIEHLbFRVVU9pyUuKpbfmGFZICsx3WSxVBjP2TqB1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lO3e+03W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3952F606A33E
	for <mptcp@lists.linux.dev>; Wed,  9 Dec 2026 10:03:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lO3e+03W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0227F1F00936;
	Wed,  9 Dec 2026 10:03:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796810598;
	bh=SXvkrnoiW9QX2bMdOd8hW5yKNtS+M1O/KzGcFK7nMLw=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=lO3e+03W9HoerV4Gh1CDS1e1K9Ec4/EJ7CLqt6kYI89vwC5BM5Y+eNRryhPPERZlN
	 BZ1BIpVTVfoKzIYkYeAZIKWA2qqxHnXFi4C5dKNthbHeuO3HtjAgvvxcluX0F2duS9
	 DRkUgHLjtSrjd3Pm+EVZrTPyH5GI37E9YuM/lrLYctdxYv3S7cRvsoA2QAqtg9O8q3
	 ygHTBdPqjaU8oofUC9o6hkXT3yz5ZeO+VmMshvcUi/VhtcOXp41/Mwj+qemzQgPQpz
	 JSCrTPrre+4VWsQNn2wXC/YwUQBRgkFh257kC/TWCwSc08hA+ziFlfZyj84TaQE3Ap
	 8iste6EwkyrWQ==
Message-ID: <sashiko-outbox-258460@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next v14 07/11] mptcp: handle SO_ZEROCOPY in
 setsockopt
Reply-To: sashiko-reviews@lists.linux.dev
To: "Geliang Tang" <geliang@kernel.org>, mptcp@lists.linux.dev
In-Reply-To: <02147b3c03a54149fff5c25ae377b56446fdd06a.1796808587.git.tanggeliang@kylinos.cn>
References: <cover.1796808587.git.tanggeliang@kylinos.cn>
 <02147b3c03a54149fff5c25ae377b56446fdd06a.1796808587.git.tanggeliang@kylinos.cn>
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
Date: Wed, 09 Dec 2026 10:03:17 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] mptcp: pure-zerocopy truesize undercount for multi-page folios
- [Medium] mptcp: failed sendmsg() corrupts zerocopy flag on reused ubuf
- [Medium] mptcp: data race on uarg->zerocopy in mptcp_sendmsg()
- [Medium] mptcp: mptcp_pending_tail() defeats zerocopy ubuf reuse and
  skb coalescing
--

commit 4223d3fcb6b77b51f3866d0ca891b11aa58f4301
Author: Geliang Tang <geliang@kernel.org>

mptcp: handle SO_ZEROCOPY in setsockopt

This commit enables SO_ZEROCOPY in the MPTCP SOL_SOCKET setsockopt path
and propagates SOCK_ZEROCOPY to existing and newly synced subflows.

> diff --git a/net/mptcp/sockopt.c b/net/mptcp/sockopt.c
> index 922f6ae5c80cb..3391f7a9d9834 100644
> --- a/net/mptcp/sockopt.c
> +++ b/net/mptcp/sockopt.c
> @@ -184,6 +184,31 @@ static int mptcp_setsockopt_sol_socket_tstamp(struct=
 mptcp_sock *msk, int optnam
>  	return 0;
>  }
> =20
> +static int mptcp_setsockopt_sol_socket_zerocopy(struct mptcp_sock *msk, =
int val)
> +{
> +	struct mptcp_subflow_context *subflow;
> +	struct sock *sk =3D (struct sock *)msk;
> +
> +	if (val !=3D 0 && val !=3D 1)
> +		return -EINVAL;
> +
> +	lock_sock(sk);
> +	sock_valbool_flag(sk, SOCK_ZEROCOPY, val);

[Severity: High]
Now that SO_ZEROCOPY makes the MSG_ZEROCOPY transmit path from commit
"mptcp: add MSG_ZEROCOPY support" reachable, can mptcp_sendmsg_frag()
underflow skb->truesize on multi-page folios?

When userspace sends a buffer larger than PAGE_SIZE backed by a compound
folio (such as a 2 MiB transparent huge page),
mptcp_sendmsg_zerocopy_iter() coalesces contiguous pages of that folio
into one mptcp_data_frag.  mptcp_sendmsg_frag() then charges only a
single PAGE_SIZE for the whole multi-page slice:

net/mptcp/protocol.c:mptcp_sendmsg_frag() {
    ...
	zc =3D skb_zcopy_pure(skb);
	truesize =3D (!can_coalesce && zc) ? PAGE_SIZE : copy;

	skb->len +=3D copy;
	skb->data_len +=3D copy;
	skb->truesize +=3D truesize;
	sk_wmem_queued_add(ssk, truesize);
    ...
}

That leaves skb->truesize smaller than skb->len.  When tso_fragment() or
tcp_trim_head() later subtracts the split or trimmed length, unsigned
skb->truesize underflows to ~4 GiB, which saturates ssk->sk_wmem_alloc
in __tcp_transmit_skb(), stalls TSQ, and permanently leaks the subflow
sock.

Charging truesize for all pages spanned by the slice (for example
PAGE_ALIGN(offset_in_page(offset) + copy)) would preserve
skb->truesize >=3D skb->len.

[Severity: Medium]
Can a failed MSG_ZEROCOPY sendmsg() clear uarg->zerocopy on a ubuf
shared with an earlier successful send?

When a previous MSG_ZEROCOPY send leaves a pending dfrag in
msk->rtx_queue, the next mptcp_sendmsg() can reuse tail->ubuf via
msg_zerocopy_realloc().  If that second call passes an unmapped buffer,
mptcp_sendmsg_zerocopy_iter() returns -EFAULT, mptcp_sendmsg() sets
uarg_to_msgzc(ubuf)->zerocopy =3D 0, and the copy fallback also faults.
The same happens if MSG_FASTOPEN is passed on an established socket.

do_error then calls net_zcopy_put_abort(ubuf, true), which rolls back
sk_zckey and uarg->len but leaves zerocopy cleared, so the earlier
successful send spuriously reports SO_EE_CODE_ZEROCOPY_COPIED.

[Severity: Medium]
Is there a data race on uarg_zc->zerocopy between mptcp_sendmsg() and
msg_zerocopy_complete()?

If an earlier MSG_ZEROCOPY send pushed some fragments onto a subflow
while leaving later fragments pending in msk->rtx_queue, a subsequent
mptcp_sendmsg() can reuse tail->ubuf and clear
uarg_to_msgzc(ubuf)->zerocopy on -EFAULT copy fallback without
synchronization against softirq completions of the in-flight skbs:

CPU0 (process, lock_sock(sk))         CPU1 (<softirq>)
mptcp_sendmsg()
  ubuf =3D msg_zerocopy_realloc(...)
  /* reuses tail->ubuf */
                                      msg_zerocopy_complete(skb, ubuf, true)
                                        load uarg_zc->zerocopy (1)
  uarg_to_msgzc(ubuf)->zerocopy =3D 0
                                        store uarg_zc->zerocopy =3D 1 & true
                                          <-- lost clear / data race

Because zerocopy is a non-atomic bitfield in struct ubuf_info_msgzc,
this triggers a KCSAN data race and can lose the 0 write, omitting
SO_EE_CODE_ZEROCOPY_COPIED even though the second send fell back to
copying.

[Severity: Medium]
Does passing mptcp_pending_tail(sk) to msg_zerocopy_realloc() defeat
ubuf reuse and subflow skb coalescing on consecutive MSG_ZEROCOPY
writes?

At the end of mptcp_sendmsg(), __subflow_push_pending() pushes the new
dfrag to the subflow write queue and sets msk->first_pending to NULL
even when the resulting skb remains unsent at tcp_write_queue_tail(ssk)
(for example under MSG_MORE or TCP_CORK).  On the next sendmsg(),
mptcp_pending_tail(sk) returns NULL whenever !msk->first_pending, so
msg_zerocopy_realloc() allocates a distinct ubuf per syscall.

In mptcp_sendmsg_frag(), skb_zcopy(skb) !=3D dfrag->ubuf then mismatches
the tail skb and forces tcp_mark_push() and a new skb allocation,
defeating both ubuf batching and skb coalescing across consecutive
writes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796808587.gi=
t.tanggeliang@kylinos.cn?part=3D7
