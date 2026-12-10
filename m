Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796874057;
	b=ajqjFv2HZTIcDVoLGqGBHtq3R8JBVQhu9aWQ41enkbcuurvkT/azemNM+NcJQWfaBweb
	 6RpDd6NwaQSvmE9tO4mKIUyZXXkzMwkLJP7AQ4Y2AWb1wK/rQk/KjFfOmkrm5SKNx2UMM
	 KKiRK3JGkn7TxXGTclfJflBU9Fnpgb3p053LAOMDuTcGtycuGs8FGZXGmGHrjGhVDn2NV
	 2wvabis8heZbwLec+TV/T3+3cOMQPRnHutV3vBLk0G/sFLBO3UKnxHgHua9cfCjnSC2c/
	 W2flYAxo5olo1uzVTH7/osx2SfnOiEZ5iXRUbA4LHAOO/7QcK6IfpiJYDvrcfKRq0Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796874057;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/TzzMENGrGE8f6Yha9e3rmNCj53RouywJwJAxkTiROI=;
	b=qeSCHjcG1YOYClFWTLGj8Nw84yzqNcaME9dUpZwa1EnnyZ1epGjV1WCcA2BdZlCiaCqL
	 9+dEoFxN5qCeIpxBSAVAIr++w2DYpbHBPz2WBCwVYoT9SlFWl3jDXVsWNbNOH7deefwFZ
	 RgGXyPsTCtnvXZfVlcnZHrN2VAZYgPDJcHtmjai2kkK7Gt37TUafl6h10CeoA72CVbtUg
	 ABbhew+L7gU4W5HfRi02ucjBtDEY/yXYn8TdnO4c8o3/WuGYjIBtaVXLG0mLL9vZcVYWt
	 9GAdh6cnO0U9HbtXVmYd8uZCT+CGjjoHTWPMgNBP9gK52iPn14Uua5Mzby7uOdNnkIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ajvXuzRr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EEE9606A31A
	for <mptcp@lists.linux.dev>; Thu, 10 Dec 2026 03:40:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ajvXuzRr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4786B1F0092B;
	Thu, 10 Dec 2026 03:40:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796874057;
	bh=/TzzMENGrGE8f6Yha9e3rmNCj53RouywJwJAxkTiROI=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=ajvXuzRrG0hBIErkKk8SrAqRbQerFv2J898m//G7Sh2Sb0ALwINsnIYDdD5oORecH
	 68bO7OElwZlczs+CFB0wcHYELXMBzrWZIXf5zkDZTCqdL1sNJBUkVa4fbiuTD/cEDc
	 lOQPCsBQn7mEOCdNcKLsiPJ1l+c1bfUh9wsROzD4xXBjm8Eu3LaH7Ho6g5DBo5NQbZ
	 9zntWUQzShqHBLL0Shpa6tcyQCwQ6zWf/tGakDjNbok43wp5x6iT+3/bOuIAMNbKgY
	 fVUMt6rN9QSZBFUQovEQ6eDhdNOmz0Z50qvkpJb3hSeoUdygn/KBwhtgaHjQV48RKg
	 0b82yXDxQFinQ==
Message-ID: <sashiko-outbox-260099@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next v15 07/14] mptcp: handle SO_ZEROCOPY in
 setsockopt
Reply-To: sashiko-reviews@lists.linux.dev
To: "Geliang Tang" <geliang@kernel.org>, mptcp@lists.linux.dev
In-Reply-To: <642b01caa178243f79d01a7fa6ae8a4440270e6f.1796872674.git.tanggeliang@kylinos.cn>
References: <cover.1796872674.git.tanggeliang@kylinos.cn>
 <642b01caa178243f79d01a7fa6ae8a4440270e6f.1796872674.git.tanggeliang@kylinos.cn>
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
Date: Thu, 10 Dec 2026 03:40:56 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] mptcp: SO_ZEROCOPY exposes pinned page under-accounting in
  sk_wmem_queued
- [Medium] mptcp: skb_fill_page_desc() used on zerocopy pages in
  mptcp_sendmsg_frag()
- [Low] mptcp: data race on subflow setsockopt_seq in SO_ZEROCOPY
  setsockopt
--

commit 27fd0220bad21ddf675d1bfb67ac66c85bc74df5
Author: Geliang Tang <geliang@kernel.org>

mptcp: handle SO_ZEROCOPY in setsockopt

This commit adds SO_ZEROCOPY support to the MPTCP SOL_SOCKET setsockopt
handler, validating the option value, setting SOCK_ZEROCOPY on the msk
and its subflows, and synchronizing the flag in sync_socket_options().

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
Does enabling SOCK_ZEROCOPY allow unprivileged users to bypass sk_sndbuf
backpressure and pin excessive physical memory in msk->rtx_queue?

Once SOCK_ZEROCOPY is set, mptcp_sendmsg_zerocopy_iter() becomes reachable
from userspace, but it charges only payload bytes plus struct
mptcp_data_frag overhead to sk->sk_wmem_queued instead of PAGE_SIZE per
pinned page:

net/mptcp/protocol.c:mptcp_sendmsg_zerocopy_iter() {
	...
		truesize =3D chunk + dfrag->overhead;
		sk_mem_charge(sk, dfrag->overhead);
		net_zcopy_get(ubuf);
		WRITE_ONCE(msk->write_seq, msk->write_seq + chunk);
		sk_wmem_queued_add(sk, truesize);
	...
}

With a stalled peer, sendmsg(..., MSG_ZEROCOPY) passing 1024 1-byte iovecs
across distinct pages charges only 2 pages to RLIMIT_MEMLOCK in
mm_account_pinned_pages() and 57 bytes per dfrag to sk_wmem_queued.

Unlike plain TCP's zerocopy_fill_skb_from_iter(), which adds PAGE_SIZE per
distinct page, mptcp_send_limit() only bounds sk_wmem_queued against
sk_sndbuf.  This lets one socket pin ~29 MB on 4 KB pages (~467 MB on 64 KB
pages) at default sk_sndbuf, allowing OOM across multiple sockets.

[Severity: Medium]
Should mptcp_sendmsg_frag() use skb_fill_page_desc_noacc() when dfrag->ubuf
is set, now that SO_ZEROCOPY makes zerocopy dfrags reachable?

mptcp_sendmsg_frag() calls skb_fill_page_desc() unconditionally, invoking
page_is_pfmemalloc() to read page->lru.next without synchronization.  On
pinned user or pagecache pages, this races with VM LRU updates (lru_add_fn(=
)),
causing KCSAN data races and potentially setting spurious skb->pfmemalloc.

As in commit 326140063946 ("tcp: TX zerocopy should not sense pfmemalloc
status") and zerocopy_fill_skb_from_iter(), TX zerocopy paths using unowned
user pages should call skb_fill_page_desc_noacc().

> +	sockopt_seq_inc(msk);
> +
> +	mptcp_for_each_subflow(msk, subflow) {
> +		struct sock *ssk =3D mptcp_subflow_tcp_sock(subflow);
> +		bool slow =3D lock_sock_fast(ssk);
> +
> +		sock_valbool_flag(ssk, SOCK_ZEROCOPY, val);
> +		subflow->setsockopt_seq =3D msk->setsockopt_seq;

[Severity: Low]
Can this plain write to subflow->setsockopt_seq race with passive-open
reads on a listening socket?

On a listening MPTCP socket, the listening subflow is on msk->conn_list,
while an incoming 3rd ACK runs subflow_syn_recv_sock() in softirq context
without holding either the msk or listening subflow lock:

CPU0                                    CPU1 (<softirq>)
mptcp_setsockopt_sol_socket_zerocopy()
  lock_sock(sk)
  lock_sock_fast(ssk)
                                        tcp_v4_rcv() -> tcp_check_req()
                                          subflow_syn_recv_sock()
  subflow->setsockopt_seq =3D ...             ... =3D listener->setsockopt_=
seq
                                              <-- data race

mptcp_sockopt_sync_locked() already reads subflow->setsockopt_seq with
READ_ONCE(); using WRITE_ONCE() here (paired with READ_ONCE() in
subflow_syn_recv_sock()) would avoid a KCSAN data race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796872674.gi=
t.tanggeliang@kylinos.cn?part=3D7
