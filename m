Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796020193;
	b=P9vJtVcy7ZWRpPjZ45q09/1Uf3XTMknxo53fh8bZ62MDesiHHP/+ICcHrGudrI0puy6x
	 CU/+YYXblsdNtO3ynhZai7M15gvigktse9+bz2eQavwbDvbzt9qLaVtvewK74QDK3O6NA
	 T+/r4LfOK7lcyDBPvkNwYqeP2iphN71Cn4ARFrtq7rlFg3Jueqc50k0PSDNcvPsCpCWbY
	 138WlpyCz2mu79jcF793WWtgttwOv/k37DT94xJXh/NDrlkpKiqdZ1zpzFDb9FtaMwZVz
	 dLhpLY/ByZRBOx+WvBy/MsgRRGmHkpOESHOALiOFJqYuzPSX9DlMM3ZOZlk7PKIAExg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020193;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=0dFGlNJ1ea3Aot7jVInGtci9uSzymmtrQnLAxCuy9XU=;
	b=hrqWD4W2sH7j3+4ob+EbexwgK64dUOxIBtu4cIkxK/MhPvCcuxwBuTuMt08O3NuyVar1
	 vby1chYzQ+kn9QemVu+KIimcZFKsmuOZL50T9XBQNoIt1hOCIUytKsiNmJaY5RRskIi61
	 P8jbikhDE06nsA+LEA+UFkyJLOytPhxMgvZJboySHYjBR3uoItKx4argL46/z5SM0r2Uf
	 GZ/3f+1qS8UVpQB0oHlzzDjfg1T+pQJx3ZLrjstiGTzAPspfe4pwaSFaC+f4RjbKXM6BZ
	 Gz3P3C2GJ1HbAL+Mj8vs/Qlpbd+CL0YsvQ2RHIBgk9jR/SzEAO8njiEjXrNhQv1AkhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dolzdoxf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F864606A31C
	for <mptcp@lists.linux.dev>; Mon, 30 Nov 2026 06:29:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dolzdoxf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 895DE1F00898;
	Mon, 30 Nov 2026 06:29:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796020192;
	bh=0dFGlNJ1ea3Aot7jVInGtci9uSzymmtrQnLAxCuy9XU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=dolzdoxfGhmI0FgOg7BwEkrfAYiNzc3tEPtkXk4tJQZk/JYqPsF6+zh+m1om07RJ5
	 mmkozOUsOC0cru1sEVt5A3Ya3kGgmFlLUtaCrjAJ9pO/a8oUII8sBWGymPdbe+7G0X
	 R/cJh4IMHaHOoxE2mNCXrieJmcA1dn2K0csWSLcGpQkp2LZzhwviwcnsfNFEwWpoG9
	 gVzj7KSNKT4QsL09HCbyzwDgGryRjyTPukVMYh2FJK5ScfX4/gIoM56uwNRbu13XgB
	 j7RnwIEEkaSLJkqVSLSxksQPckgNj/fo9ilKVXWLcsvSrUjdOT8ySGb1LfJByUSQCN
	 5BstQ+SC5GgyA==
Message-ID: <sashiko-outbox-240480@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next v12 1/7] mptcp: use local variable tp in
 sendmsg_frag
Reply-To: sashiko-reviews@lists.linux.dev
To: "Geliang Tang" <geliang@kernel.org>, mptcp@lists.linux.dev
In-Reply-To: <5ea9abd443e8c9a73c094ce92610200f438a7a58.1796019473.git.tanggeliang@kylinos.cn>
References: <cover.1796019473.git.tanggeliang@kylinos.cn>
 <5ea9abd443e8c9a73c094ce92610200f438a7a58.1796019473.git.tanggeliang@kylinos.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 06:29:52 +0000
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mptcp: incomplete conversion to local variable tp in
  mptcp_sendmsg_frag()
--

commit e1a0fc5eae2c7cc5e3f3690ee2878f7fadb4d91b
Author: Geliang Tang <geliang@kernel.org>

mptcp: use local variable tp in sendmsg_frag

This commit introduces a local variable tp for tcp_sk(ssk) in
mptcp_sendmsg_frag() and replaces repeated tcp_sk(ssk) calls with it.

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index b9c6e5a615c8b..58cb11b25253d 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c
> @@ -1456,6 +1456,7 @@ static int mptcp_sendmsg_frag(struct sock *sk, stru=
ct sock *ssk,
>  	u64 data_seq =3D dfrag->data_seq + info->sent;
>  	int offset =3D dfrag->offset + info->sent;
>  	struct mptcp_sock *msk =3D mptcp_sk(sk);
> +	struct tcp_sock *tp =3D tcp_sk(ssk);
>  	bool zero_window_probe =3D false;
>  	struct mptcp_ext *mpext =3D NULL;
>  	bool can_coalesce =3D false;
> @@ -1505,14 +1506,14 @@ static int mptcp_sendmsg_frag(struct sock *sk, st=
ruct sock *ssk,
>  		mpext =3D mptcp_get_ext(skb);
>  		if (!mptcp_skb_can_collapse_to(data_seq, skb, mpext)) {
>  			TCP_SKB_CB(skb)->eor =3D 1;
> -			tcp_mark_push(tcp_sk(ssk), skb);
> +			tcp_mark_push(tp, skb);
>  			goto alloc_skb;
>  		}
> =20
>  		i =3D skb_shinfo(skb)->nr_frags;
>  		can_coalesce =3D skb_can_coalesce(skb, i, dfrag->page, offset);
>  		if (!can_coalesce && i >=3D READ_ONCE(net_hotdata.sysctl_max_skb_frags=
)) {
> -			tcp_mark_push(tcp_sk(ssk), skb);
> +			tcp_mark_push(tp, skb);
>  			goto alloc_skb;
>  		}
> =20
> @@ -1590,7 +1591,7 @@ static int mptcp_sendmsg_frag(struct sock *sk, stru=
ct sock *ssk,
>  	skb->truesize +=3D copy;
>  	sk_wmem_queued_add(ssk, copy);
>  	sk_mem_charge(ssk, copy);
> -	WRITE_ONCE(tcp_sk(ssk)->write_seq, tcp_sk(ssk)->write_seq + copy);
> +	WRITE_ONCE(tp->write_seq, tp->write_seq + copy);
>  	TCP_SKB_CB(skb)->end_seq +=3D copy;
>  	tcp_skb_pcount_set(skb, 0);
> =20

[Severity: Low]
This isn't a bug, but two other tcp_sk(ssk) calls remain in
mptcp_sendmsg_frag() and could also use tp:

net/mptcp/protocol.c:mptcp_sendmsg_frag() {
    ...
	if (unlikely(before64(data_seq, msk->snd_nxt) &&
		     !test_bit(MPTCP_JOINED, &msk->flags) &&
		     after(tcp_sk(ssk)->snd_una, subflow->opt_ack_seq))) {
    ...
	if (unlikely(before64(data_seq, msk->snd_nxt))) {
		mptcp_subflow_ctx(ssk)->old_data_end =3D tcp_sk(ssk)->write_seq;
		mptcp_subflow_ctx(ssk)->old_data_pending =3D 1;
	}
    ...
}

Converting those as well would avoid the remaining tcp_sk(ssk) evaluations
(including the redundant WARN_ON() check under CONFIG_DEBUG_NET).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796019473.gi=
t.tanggeliang@kylinos.cn?part=3D1
