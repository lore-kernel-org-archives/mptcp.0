Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798484674;
	b=f2po7qEG/oXxwosGPYAj1Fx7ov4xkhvbzpWR7YCV9ed7uFXAsNVqOn02iG+mwwDi8ykX
	 232uyDaDGAmC6p3CZCK4eQGY+FAgFoI1VcR9zoWOztJTofE3BcxfdLDzhrfSWghh+KvYZ
	 CvWyUOTKqtkBA+9SMZdVIySwnILT/EozfZ8z4DYVHVS83BoR1BWgIt1J5UhqfZJgdBJLt
	 bDX2EMrNv63IF8YlrSI3YZfl7alsVvulJlztA+1CJAKhoWLcBjKsQFQqUVmTFPNikcU3M
	 GITX6/zPgUkSxn28PUoaa4X+VshJIAiVng4uVjXoFg8/k2WEUdBcEywXlVEbqrpRDpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798484674;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ExEA/P46X0GdxyqLSAWmb0RIUpB3d9hhI4GLHJkqgRM=;
	b=TZntrHNORY8fmYNfH/7KNU0U5+Rm0vFT+LDxRsgiDOOVKaXlsr4R223OqHQPUYYiYUKy
	 WEFch2fg+/wOjvXH5DK9DO/yPDpF9aN5IKqaJ1e+qGNaWldW4TK1I034OMyDJ3ni1XoAb
	 T4eH9VqFiOhalG0wue6Nj7Ny2M37LjDZQ3LlU/qcYWUm39XJq5uD8emN26qrc472gSjuh
	 pFSsQvl3AWzpRgyIZwSQSHljNuPXTSacyM5wI0B5VH6njbTDpgl4Ps8WJCkLerMrDt/qL
	 ENKmtGYaryCohEXJ60KwUVe0G6VcR+pqfwGu8wplAp5lxiLx3ch5bE4mYNs22gYLg+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=heDlO+Px;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0150606A31F
	for <mptcp@lists.linux.dev>; Mon, 28 Dec 2026 19:04:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=heDlO+Px
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 893011F000DA;
	Mon, 28 Dec 2026 19:04:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798484674;
	bh=ExEA/P46X0GdxyqLSAWmb0RIUpB3d9hhI4GLHJkqgRM=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=heDlO+Px/FNWUkCs/Mym4LRfPe2UlTQjHgdaAK9Q79eEh8ivnv+9UBQlus7wR2RSu
	 1t6PS79jwjjsXfDoblEWh13P1fdYRRt8RfsXZrvUYX9c67rELekGujdD09vFr1u2s1
	 YxH8f3PCnUedFu7WHC5rdbHytDojirN7NEnlGxMIr0Rzd1V56spHR0D+jyvTx6LxUo
	 LvXvlsemNkiSj26+SJIAa7dva9RRxQhWFYv7buL9Jhq6Gnb3QcraUCNArCAhZO5PeP
	 yv9nKCLo0xDq+HyJDzLb3ties9svQkFnp5UDsNx2LA5FrRewiRIMuFhS2eVIIpJkid
	 RfX7kqMz23x5Q==
Message-ID: <sashiko-outbox-290726@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next mptcp-net 4/4] mptcp: merge small writes with
 data already sent
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261228-mptcp-rcv-small-skbs-v1-4-1975cdfb2435@kernel.org>
References: <20261228-mptcp-rcv-small-skbs-v1-0-1975cdfb2435@kernel.org>
 <20261228-mptcp-rcv-small-skbs-v1-4-1975cdfb2435@kernel.org>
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
Date: Mon, 28 Dec 2026 19:04:34 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mptcp: __mptcp_clean_una() skips uncharging ACKed prefix on
  collapsed dfrag
--

commit 12ecef8c6f3fed2dcbb7fd65de7cb757fe876fa8
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

mptcp: merge small writes with data already sent

This commit replaces mptcp_pending_tail() with mptcp_rtx_tail() in
mptcp_sendmsg() so new writes can collapse into the tail data fragment
even after its existing bytes have already been sent.

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index 9dbf5b0d06781..5564ea0b9f929 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c
> @@ -2185,10 +2185,10 @@ static int mptcp_sendmsg(struct sock *sk, struct =
msghdr *msg, size_t len)
>  		if (!copy_limit)
>  			goto wait_for_memory;
> =20
> -		/* reuse tail pfrag, if possible, or carve a new one from the
> -		 * page allocator
> +		/* reuse tail pfrag, if possible, even if already sent, or carve
> +		 * a new one from the page allocator
>  		 */
> -		dfrag =3D mptcp_pending_tail(sk);
> +		dfrag =3D mptcp_rtx_tail(sk);
>  		dfrag_collapsed =3D mptcp_frag_can_collapse_to(msk, pfrag, dfrag);
>  		if (!dfrag_collapsed) {
>  			if (!mptcp_page_frag_refill(sk, pfrag))

[Severity: Medium]
Can collapsing new writes onto an already-sent dfrag leave its ACKed prefix
uncharged in __mptcp_clean_una()?

If appended bytes cannot be pushed immediately (for example, with a zero
peer window) and all sent bytes are ACKed (msk->snd_una =3D=3D msk->snd_nxt=
),
__mptcp_clean_una() skips both dfrag_clear() and partial trimming because
mptcp_rtx_head() returns NULL:

net/mptcp/protocol.h:mptcp_rtx_head() {
	if (msk->snd_una =3D=3D msk->snd_nxt)
		return NULL;

	return list_first_entry_or_null(&msk->rtx_queue, struct mptcp_data_frag, l=
ist);
}

As a result, dfrag_uncharge() is skipped and up to nearly a full page_frag
of already-ACKed data stays charged to sk->sk_wmem_queued, which can
suppress mptcp_write_space() and stall mptcp_sendmsg() until the unsent
tail is pushed and ACKed.

In recovery mode, leaving that ACKed prefix untrimmed at msk->first_pending
can also cause __subflow_push_pending() to retransmit already-ACKed bytes.

Using list_first_entry_or_null(&msk->rtx_queue, struct mptcp_data_frag,
list) instead of mptcp_rtx_head(sk) for partial trimming in
__mptcp_clean_una() would trim and uncharge the ACKed prefix when
snd_una =3D=3D snd_nxt.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-mptcp-rcv-=
small-skbs-v1-0-1975cdfb2435@kernel.org?part=3D4
