Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800944;
	b=LA+DNs87PgvMMnSQu5GEtW1sZmP5Lu34usVCkwvMD/8jVevhdCSJBU8NypHWpACSAx11
	 Gvps5+84158/vekmXfbpAKMo7e3oxAg1NDqEsYC7Fq0shuvDTZ6yILFHOSXHaPzOetqkd
	 Ozo2rGAmhzvsJ6wWAsaVR/cbvcY70N3VU5irSw/WmASU3YvJ1lLcPRlXDRXzy8hs3TH+W
	 59ZoRChWUzpqZvCAoYW3Ll8rMmEYE318Go9mVkm9KHCtEfOrAxVvp37xozJiK461Or6tP
	 ofnrdR/M1oJ0y7+OfBjIk0p6oyUluQQ0ExY8QneAva/aFshJAxCAd8eMEICGUF7lwAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800944;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SYT8otwl2Jua9fSbFalnLIir7mbJH/a3RvMEq4xrbwQ=;
	b=UxiuSVAIBuX2nSjGgSejUf/hmGUfYfHrus4X6fDOstNk35pUmobnq0jpAQub/E+JxJRo
	 4OHiNiLHVvQiTyzYrS24fka7VS/BW8KpAeLc2wuxixYqmojaQRU6rEq+ociIIg6FR/Iln
	 kjMcO7PeVB1T3wK2fln/U7CODFJ5z1Oz5H5efPnntIi+LftrGzUhalE3/3q9foB4/IkWC
	 vkr/OP8hfgGrTfvt/d4MYFULKIBEyYZWEE2rmqMLbx/2Y/n8btXwythLD6BJJZUqAf+YQ
	 mTyp1EXfcB6e4NGlWDcU/cB7esOLPs09dY2D4yewDxqnbZ/Hf8AeMkPDy/z6BUIQt3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FKD9bno9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B952606A31D
	for <mptcp@lists.linux.dev>; Wed,  9 Dec 2026 07:22:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FKD9bno9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0D171F0092B;
	Wed,  9 Dec 2026 07:22:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796800944;
	bh=SYT8otwl2Jua9fSbFalnLIir7mbJH/a3RvMEq4xrbwQ=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=FKD9bno9Rt2uUZHN3RwKy6C2FgZPz48CKtKuvxKk7bKnMYLWyny/VjzBmZ5dpLQDX
	 gUbYsEPKibC41XPm6Etk12tTVOaiTn0y/v4NclDXuhSJxGuivq40gjKMiGtOWMGNOr
	 iuTjZ3NsRLZoVHAsGNxO1tH1RcxbJR2dUI7kSH8qED+QhatMAaN9/e31Fo7MH05KdE
	 FbwcffIGCNXnNVJGD1cfGI1dNGMYpix3AdoKhO0NnqNnfRJEx9b0dLCPj57TQW+fI4
	 5APzm+GIBAD+aMzJds3XMirz5wO6QQ1y0FM6Dtvl6H+9BKKYLlwWLrUp+kebEH/smu
	 ov5PQnGZB6JRw==
Message-ID: <sashiko-outbox-258216@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next v13 10/10] mptcp: forward ICMP errors to the
 msk error queue
Reply-To: sashiko-reviews@lists.linux.dev
To: "Geliang Tang" <geliang@kernel.org>, mptcp@lists.linux.dev
In-Reply-To: <decf23dcf7a339cc94492dd72bb4d4956625d713.1796798997.git.tanggeliang@kylinos.cn>
References: <cover.1796798997.git.tanggeliang@kylinos.cn>
 <decf23dcf7a339cc94492dd72bb4d4956625d713.1796798997.git.tanggeliang@kylinos.cn>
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
Date: Wed, 09 Dec 2026 07:22:23 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mptcp: RECVERR/RECVERR6 check reads stale msk bits after
  early fallback
- [Low] mptcp: commit message and docs contradict MP_JOIN ICMP error
  dropping
--

commit f55ca242936ea50c73a4d664a4aa479cd56c4b18
Author: Geliang Tang <geliang@kernel.org>

mptcp: forward ICMP errors to the msk error queue

This commit forwards SO_EE_ORIGIN_ICMP and SO_EE_ORIGIN_ICMP6 error queue
records from the initial subflow to the parent MPTCP socket when IP_RECVERR
or IPV6_RECVERR is enabled, and documents the behavior.

> diff --git a/Documentation/networking/mptcp.rst b/Documentation/networkin=
g/mptcp.rst
> index b6753ffb9c9a6..8f91bb4f41c66 100644
> --- a/Documentation/networking/mptcp.rst
> +++ b/Documentation/networking/mptcp.rst
> @@ -126,6 +126,12 @@ Generally, the same value is propagated to all subfl=
ows, including the ones
>  created after the calls to ``setsockopt()``. eBPF can be used to set dif=
ferent
>  values per subflow.
> =20
> +Applications can enable ``IP_RECVERR`` or ``IPV6_RECVERR`` before
> +``connect()`` to receive ICMP errors for the initial subflow's handshake.
> +A queued error sets ``POLLERR`` and can be read with ``recvmsg(MSG_ERRQU=
EUE)``
> +on the MPTCP socket. Errors from MP_JOIN handshakes stay private to the
> +affected subflow.

[Severity: Low]
Are MP_JOIN handshake ICMP errors actually kept on the subflow?

When an MP_JOIN subflow queues an ICMP error, subflow_error_report() runs
__mptcp_subflow_splice_errqueue(), which dequeues every skb from
ssk->sk_error_queue and frees it with kfree_skb().

Both this sentence and the commit message ("kept in the subflow") imply the
error records stay queued on the subflow rather than being dropped.

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index 586e03485d776..a63dc316616cd 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c
> @@ -920,12 +920,29 @@ static bool __mptcp_ofo_queue(struct mptcp_sock *ms=
k)
>  	return moved;
>  }
> =20
> -static bool mptcp_errqueue_skb_forwardable(const struct sk_buff *skb)
> +static bool mptcp_errqueue_skb_forwardable(const struct sock *sk,
> +					   const struct sock *ssk,
> +					   const struct sk_buff *skb)
>  {
> -	/* Subflow-level ICMP errors are dropped: the legacy RECVERR ABI
> -	 * cannot convey their per-subflow peer identity.
> +	u8 origin =3D SKB_EXT_ERR(skb)->ee.ee_origin;
> +
> +	if (origin =3D=3D SO_EE_ORIGIN_TIMESTAMPING)
> +		return true;
> +
> +	/* TCP queues ICMP errors for failed handshakes. Only the initial
> +	 * subflow's SYN was sent to the peer specified by connect().
>  	 */
> -	return SKB_EXT_ERR(skb)->ee.ee_origin =3D=3D SO_EE_ORIGIN_TIMESTAMPING;
> +	if (ssk !=3D mptcp_sk(sk)->first)
> +		return false;
> +
> +	switch (origin) {
> +	case SO_EE_ORIGIN_ICMP:
> +		return inet_test_bit(RECVERR, sk);
> +	case SO_EE_ORIGIN_ICMP6:
> +		return inet6_test_bit(RECVERR6, sk);
> +	default:
> +		return false;
> +	}
>  }

[Severity: Medium]
Can testing RECVERR and RECVERR6 on sk read stale flags after early TCP
fallback?

If mptcp_early_fallback() runs while ssk is still in TCP_SYN_SENT (such as =
in
mptcp_connect()), later mptcp_setsockopt() calls delegate directly to
tcp_setsockopt(ssk, ...) via __mptcp_tcp_fallback(), leaving sk's RECVERR
flags unchanged.

Enabling IP_RECVERR or IPV6_RECVERR after early fallback then drops queued
ICMP handshake errors even though getsockopt() reports the option enabled,
and disabling IP_RECVERR still forwards IPv4 ICMP errors.

Because RECVERR and RECVERR6 are already synced to ssk before fallback,
checking ssk instead of sk avoids the mismatch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796798997.gi=
t.tanggeliang@kylinos.cn?part=3D10
