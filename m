Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796722575;
	b=GVcYvujERF/jtQOYcbrLGmbTTt4MSsUd3j7Z5Tm0TvO4O9grfdUsKUUJWcAw2Qe//MdX
	 Kep/49tzhx8Vu8/BGRxBU4+7aadbIM4NJfprUe3PKWc/J4+8YcpLAYrxbr+aoOmlRwBC4
	 T3faxicIbG8w7alSgoGIGrnDQaugdd9qGNcijN/rnWQMgefRHsiLtNhW0Irrk/eteuhP8
	 HosnQdj8zcUAWJzcn7Z+H8yoxFp6jjFKM6FKkOjZfys7kGBYi8V6soIB3eF67KJt72oof
	 kUsrMAgcURqWo6lMpb4kfgZYfSLQbshdJs8XruKBlEMm4umcGS2te89uVT1KlOIg6Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796722575;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IjBzQdKvVE6wVNhUw6Yb9FUcmZ4KwPF278b9IzwPcbo=;
	b=DSgvUYpZsfqrRvT/S+k9YpE1XKj/MH8HZ8aiwx6Qw07FRmWGRqeo/OW5aFTQP0RAMD/g
	 GTqUtyOJIPhWXjw4QiZ+AcYZnbbc8kob13m2yLFgpbWLqkujSl9F+u9D2mfSAOA2/FbJf
	 TLkMGK0qiRhUZXjjhxMUXMeSV0zJNTUAOmh8ahdt/tpalSOAiP5C8sFyUarrc0efqFPmO
	 d1xyApBSuEht+TzrkXF4rYRRkq75b55LrSimHvqB0q7dkhhfd4F3nXCzIvX0Mz54p5KZs
	 ywQeRdXuOBCNsCNnun3JeI6OvI7DxHdDrMlTVsVHO2fFQUeTV66Y8zdNeymrX5rLuHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e3GR0sKU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13EFB606A68E
	for <mptcp@lists.linux.dev>; Tue,  8 Dec 2026 09:36:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e3GR0sKU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 887C01F00A13;
	Tue,  8 Dec 2026 09:36:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796722574;
	bh=IjBzQdKvVE6wVNhUw6Yb9FUcmZ4KwPF278b9IzwPcbo=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=e3GR0sKUpEKHRjQMIRXG7yHsOF0lvAQVx8otk60a4/8TAOPikuvAIZvtpI4QqZb41
	 WHPhF27Rig+0MLyjl+N4h9rr0wswmQyr0b9+WrNYCRho/EG8gwuRz0xzqUdSXSITLL
	 AVLX8W1+d26pO/ChLiTFSRk2Bad7Zq6ee9rIK/NWFz70rz3M/St0Z4Im/7m76lHexP
	 yaHhjBXq9n2SY9BjdnwrSzQ2TQdgbdlO6ZphB2GnAn8huFpPZOT9FxU8iX2OeU7McC
	 bBf9sSPC/TppZ0HnIS77FrqtXcZn+Ef4VQfNC/51ScTt9j2mwkr/S8hbS0utBsEoQw
	 Fknhj0eqSX7pg==
Message-ID: <sashiko-outbox-256113@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next 3/4] mptcp: drop skbs beyond the DATA_FIN
Reply-To: sashiko-reviews@lists.linux.dev
To: "Geliang Tang" <geliang@kernel.org>, mptcp@lists.linux.dev
In-Reply-To: <0739070b53ea011fd0a38fdcce4b9e4d408247ef.1796720923.git.tanggeliang@kylinos.cn>
References: <cover.1796720923.git.tanggeliang@kylinos.cn>
 <0739070b53ea011fd0a38fdcce4b9e4d408247ef.1796720923.git.tanggeliang@kylinos.cn>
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
Date: Tue, 08 Dec 2026 09:36:14 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] mptcp: coalescing across DATA_FIN causes mptcp_post_data_fin()
  to drop data
- [Medium] mptcp: post-DATA_FIN OoO skbs stay stranded in
  out_of_order_queue
- [Medium] mptcp: pre-DATA_FIN duplicates miscounted as DataFinDrop
  after DATA_FIN
- [Low] mptcp: commit message cites nonexistent /proc/net/mptcp for
  DataFinDrop
--

commit a6e70cb1d1f1633c4588a8e03863267792a82fca
Author: Geliang Tang <geliang@kernel.org>

mptcp: drop skbs beyond the DATA_FIN

This commit adds mptcp_post_data_fin() and calls it from
__mptcp_move_skb() and __mptcp_ofo_queue() to drop skbs that arrive
after a consumed DATA_FIN or extend past a pending rcv_data_fin_seq,
recording those drops in a new DataFinDrop MIB counter.

> Add a DataFinDrop MIB counter and increment it at both drop sites, so
> these drops are visible in /proc/net/mptcp instead of only sk_drops.

[Severity: Low]
Should this refer to /proc/net/netstat instead of /proc/net/mptcp?
mptcp_snmp_list is exported under MPTcpExt via mptcp_seq_show() in
netstat_seq_show(), and there is no /proc/net/mptcp entry.

[ ... ]

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index 83920fbcf69c9..135dacf23325d 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c
> @@ -452,6 +452,23 @@ static void mptcp_init_skb(struct sock *ssk, struct =
sk_buff *skb, int offset,
>  	skb_dst_drop(skb);
>  }
> =20
> +static bool mptcp_post_data_fin(struct sock *sk, const struct sk_buff *s=
kb)
> +{
> +	const struct mptcp_sock *msk =3D mptcp_sk(sk);
> +
> +	/* A consumed DATA_FIN ends the byte stream. */
> +	if ((READ_ONCE(sk->sk_shutdown) & RCV_SHUTDOWN) &&
> +	    ((1 << inet_sk_state_load(sk)) &
> +	     (TCPF_CLOSE_WAIT | TCPF_LAST_ACK | TCPF_CLOSING | TCPF_CLOSE)))
> +		return true;

[Severity: Medium]
Can this branch miscount legitimate pre-DATA_FIN duplicates as
DataFinDrop?

Both __mptcp_move_skb() and __mptcp_ofo_queue() call
mptcp_post_data_fin() before their MPTCP_MIB_DUPDATA checks.  Because
this branch returns true unconditionally once DATA_FIN is consumed,
any racing duplicate is counted as DataFinDrop instead of DuplicateData.

This can happen on a multi-subflow connection when a reinjected final
segment passes subflow_data_ready() before mptcp_data_lock is taken and
reaches __mptcp_move_skb() after mptcp_check_data_fin() has consumed the
DATA_FIN.  Running the duplicate check first would avoid the miscount.

> +	if (!READ_ONCE(msk->rcv_data_fin))
> +		return false;
> +
> +	smp_rmb(); /* pair with smp_wmb in mptcp_update_rcv_data_fin */
> +	/* Keep ack_seq from advancing past a pending DATA_FIN. */
> +	return after64(MPTCP_SKB_CB(skb)->end_seq, READ_ONCE(msk->rcv_data_fin_=
seq));
> +}

[Severity: High]
Will dropping a whole skb that straddles rcv_data_fin_seq lose valid
pre-DATA_FIN data when coalescing merged it with a post-DATA_FIN skb?

While sock_owned_by_user(sk) is true, __mptcp_add_backlog() coalesces
adjacent skbs from the same subflow without checking
mptcp_post_data_fin().  A valid final segment [100, 150) with DATA_FIN
at 150 followed by [150, 200) merges into [100, 200) on backlog_list.

When the backlog drains into __mptcp_move_skb(), mptcp_post_data_fin()
drops the entire merged skb.  The valid bytes [100, 150) are lost and
msk->ack_seq stays stuck at 100, so mptcp_pending_data_fin() never fires
and the connection stalls.

The same occurs when mptcp_data_queue_ofo() coalesces pre- and
post-DATA_FIN skbs before DATA_FIN arrives.  Also, __mptcp_add_backlog()
only short-circuits TCP_CLOSE, so it keeps queueing post-DATA_FIN skbs
in TCP_CLOSE_WAIT, TCP_LAST_ACK, and TCP_CLOSING.

[ ... ]

> @@ -904,6 +927,13 @@ static bool __mptcp_ofo_queue(struct mptcp_sock *msk)
>  		p =3D rb_next(p);
>  		rb_erase(&skb->rbnode, &msk->out_of_order_queue);
> =20
> +		/* The DATA_FIN may have arrived after this skb was queued. */
> +		if (unlikely(mptcp_post_data_fin(sk, skb))) {
> +			MPTCP_INC_STATS(sock_net(sk), MPTCP_MIB_DATAFINDROP);
> +			mptcp_drop(sk, skb);
> +			continue;
> +		}

[Severity: Medium]
Does dropping a post-DATA_FIN skb here leave remaining post-DATA_FIN
skbs stranded in msk->out_of_order_queue?

Just above this check, __mptcp_ofo_queue() breaks out of the loop once
map_seq is after msk->ack_seq.  Because dropping a post-DATA_FIN skb
leaves msk->ack_seq unchanged, any subsequent uncoalesced skb or skb
past a sequence gap stops the walk immediately.

mptcp_check_data_fin() does not purge msk->out_of_order_queue when
consuming the DATA_FIN, so those skbs stay charged to sk_rmem_alloc
until mptcp_destroy_common() runs, and DataFinDrop is not incremented
for them.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796720923.gi=
t.tanggeliang@kylinos.cn?part=3D3
