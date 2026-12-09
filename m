Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800671;
	b=pzAbqAVLA/iUgrP473Ab54VciAYCl344h74OwDQl+uCC20j1eP+NmfUHNjHXxUvdApP4
	 33nOnsKXkfb0T9wse3TrkfQcTAb5j8+82TbI4Chw7PH0WPjS8k0GLYuF+sXvxaggVl7Di
	 e1aU2SUmfmsS1CtWlPc0DFAMxNm574wOA5ACzJsWID+SrQTqVrxtNh48IdAPzPOtJyi6Y
	 nDd3CAymNzt6IDe2ITBvQJbAcAZjKkFYIDU8vGw6+yKlE91h16GB2lawnvm1ZUpnyvj3H
	 JfM16TxCNfJVgX6MA8Ip47hxTudD6pT8bocMo+0QfIYzyqROXWwtXZvoV9claT2Uniw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800671;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=npMi/oYapg5Jd3IcRlb7JwDEV91j7aG7T28K4qkICL8=;
	b=MH0ziTgFJu9yEcAlYczOQDKcm9ILTm7FHbphd00S03U3JGeLLnORlt1gllp22740x7Wj
	 +UwNiS3ZG3/4tzJhVrO0do2aP76NTiqkWr0s61y/mJiV/dHgEjm49YYlY7RdzeCRsdOnS
	 eXfFgN/7a59WI4l1GRU54PExFJjE/pacZmov6G/rRGpkYhkT2er6u33oDohrG6pzscH9W
	 +1Ar9vU28h2GhDu0+wXF3aUvQKslU0w20RtYy7612L9WOuA7HMVwimJtoyu7wOdz7Rk1F
	 rntHt8TU5cC0dupMwN5ueev3R004Q3ArssKByCDmDXhMRGlVzZHrY6FUbd38NXDSSZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MLQJKWac;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D691606A31D
	for <mptcp@lists.linux.dev>; Wed,  9 Dec 2026 07:17:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MLQJKWac
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F36601F0092B;
	Wed,  9 Dec 2026 07:17:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796800671;
	bh=npMi/oYapg5Jd3IcRlb7JwDEV91j7aG7T28K4qkICL8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=MLQJKWac/7fsxm002X4P/Ge7d6oLEqZxiFEvJrx4F5k8raNDOM/ULmWfuJRZ81Xg4
	 ioOzkrBo5tMaTyXwS/TcyJm9kdN908h2Yqb9GpJ/FFZOMzDbRmf4kdpjK5F7nfI3aJ
	 KK+nwHn+kQhmYM3/sIX9d5LWHpfuKYbnz0IHkc3tSIRXbiBfrqUUb23Cuna39WBbxv
	 SJLtr3lraqVdKFw7PNLzZhjxkXopNc7cWmYAliLFWgd3snK51YeYbYtyc82dTKUKBj
	 wsduHeDxL8LZtZFNA+5XwXcopzpQpRmqB1jrpqwas+sm4LL8z0nqYy/itxRZ1Y2Ap2
	 BRQqsz6Z9h8Hg==
Message-ID: <sashiko-outbox-258210@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next v13 06/10] mptcp: handle SO_ZEROCOPY in
 setsockopt
Reply-To: sashiko-reviews@lists.linux.dev
To: "Geliang Tang" <geliang@kernel.org>, mptcp@lists.linux.dev
In-Reply-To: <7349c3a3b5514e664651435e7424daa786a834fe.1796798997.git.tanggeliang@kylinos.cn>
References: <cover.1796798997.git.tanggeliang@kylinos.cn>
 <7349c3a3b5514e664651435e7424daa786a834fe.1796798997.git.tanggeliang@kylinos.cn>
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
Date: Wed, 09 Dec 2026 07:17:50 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mptcp: unscheduled sk_mem_charge() on reused zc skb in
  mptcp_sendmsg_frag()
- [Medium] mptcp: data race on ubuf zerocopy flag in
  mptcp_sendmsg_frag()
--

commit d9d94145eb6c48eaeed901795d3c0b544c48f438
Author: Geliang Tang <geliang@kernel.org>

mptcp: handle SO_ZEROCOPY in setsockopt

This commit enables SO_ZEROCOPY on MPTCP sockets through SOL_SOCKET
setsockopt and propagates the SOCK_ZEROCOPY flag to subflows.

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

[Severity: Medium]
Can exposing SO_ZEROCOPY let mptcp_sendmsg_frag() call sk_mem_charge()
without a matching tcp_wmem_schedule()?

When mptcp_sendmsg_frag() reuses the write-queue tail skb with the same
dfrag->ubuf, it gates tcp_wmem_schedule() on current NETIF_F_SG, does not
update SKBFL_PURE_ZEROCOPY on reuse, and then gates sk_mem_charge() on
skb_zcopy_pure(skb):

net/mptcp/protocol.c:mptcp_sendmsg_frag() {
	...
	zc =3D dfrag->ubuf && (ssk->sk_route_caps & NETIF_F_SG);
	if (!zc) {
		...
		avail =3D tcp_wmem_schedule(ssk, copy);
	...
	zc =3D skb_zcopy_pure(skb);
	...
	if (!zc)
		sk_mem_charge(ssk, copy);
}

If the tail skb was populated while ssk->sk_route_caps lacked NETIF_F_SG
(for example after inet_sk_rebuild_header() cleared sk_route_caps on a
routing failure) and is reused after sk_setup_caps() restores NETIF_F_SG,
tcp_wmem_schedule() is skipped while sk_mem_charge() still runs.  This
drives ssk->sk_forward_alloc negative and bypasses tcp_mem and memcg
write-memory limits.  Conversely, losing NETIF_F_SG while reusing a pure
zerocopy skb schedules memory without charging it.

Gating tcp_wmem_schedule() on !skb_zcopy_pure(skb) (matching
tcp_sendmsg_locked()) or avoiding skb reuse when skb_zcopy_pure(skb)
disagrees with NETIF_F_SG would keep scheduling and charging aligned.

[Severity: Medium]
Does enabling SO_ZEROCOPY also expose a data race on
uarg_to_msgzc(dfrag->ubuf)->zerocopy between mptcp_sendmsg_frag() and
msg_zerocopy_complete()?

mptcp_sendmsg() shares one struct ubuf_info_msgzc across all fragments of
a MSG_ZEROCOPY send.  If one fragment completes in softirq on a subflow
with NETIF_F_SG while another fragment is pushed onto a subflow without
NETIF_F_SG, mptcp_sendmsg_frag() writes zerocopy =3D 0 concurrently with
msg_zerocopy_complete()'s non-atomic read-modify-write on the u16
zerocopy:1 bitfield:

CPU0                              CPU1 (<softirq>)
mptcp_sendmsg_frag() [ssk2]       msg_zerocopy_complete(..., true) [ssk1]
                                    tmp =3D uarg_zc->zerocopy (1)
  uarg_zc->zerocopy =3D 0
                                    uarg_zc->zerocopy =3D tmp & 1  <-- race

When CPU1 loads 1 before CPU0 clears it and stores 1 & true afterward,
CPU0's clear is lost and userspace receives a completion without
SO_EE_CODE_ZEROCOPY_COPIED.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796798997.gi=
t.tanggeliang@kylinos.cn?part=3D6
