Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797765446;
	b=tc3msyt5HXoNYVGeLhDIFwadSfooVfjNLEEl+sqcp1hyBsXXv+yBo1dz8pZ5EsEE8/jU
	 30lleeGIijJcQeh+P8/I17IFqLBLTP0tljRN1jhcLG47WlySGriKiwktFRpBE+xJtZEsF
	 asOyZE++d9aROGcxkitt6x28hVbDTAs0lrd5pREFHV0iRFnNYI/Q2FSYQK5H7QAo9n5H2
	 zY67uB0BuiSVUy4ot770jZS5kRpLajpbuxyKo+1xOCaGi+JMeBzypTaG4NwzXN4tHITkU
	 S8Thkgqq2uoNfVXSstmoOM/5hwVUCJ88681eZSylIxqGKq49pbGJVR2h76jskR0v3Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797765446;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WjKdHuJZ32CQwMM6njp6smqkLiCcyZnScJxqlNiP1+I=;
	b=YdIVfe6OJ2kMltyphDOCc9nOdKCIptCMKPG0qLew9ADiFW9NnD4vGiYFYyNgRAYGgEsh
	 jjE/eeW8UUfc4hxYgHc+hdmAG427ijwdf9mpe7iIRW9mq3z21uD5KpJYQFd3LbbnNiLSD
	 MMMrHqHx+Tw+d50zSVHWYTW49dH+IIS7iRqE2rk26YnANXEKW+VRgl6elD4LTtzVRmHd0
	 OdJv8WENw5v1PU+BOUKPTfyt/fTUCJiuh71tSe/YyfpT+hekuVkLhwxLXyF/Xg3YR8hDc
	 WqKP98LI21RtyhxPU1IquTflmfJXeDLLF/Z7xvEAgGmcUay/jGAiK+MB3CQ91EMH1oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="TNv/4dXH";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE478606A31A
	for <mptcp@lists.linux.dev>; Sun, 20 Dec 2026 11:17:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TNv/4dXH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BE3C1F000D9;
	Sun, 20 Dec 2026 11:17:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797765446;
	bh=WjKdHuJZ32CQwMM6njp6smqkLiCcyZnScJxqlNiP1+I=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=TNv/4dXH25CNBIL8AaPNLbgFEQgZu23uwRb0QuqET4dtvlmBb3Q4NQDeKgYyz1lYB
	 qj/Jpg9zrOEEJPR8ZGN/xF+UClMtv3jAfPIoC5iCdXZF6Sjog3z4SJ8Azy2vMOaNtj
	 QibyXVwlj+vfrZV/4Oia9HAGmOXTZKTu5rHmoXpg7G7Uhii6T+T+QCmF+lbP3bBIfB
	 dfDaBv1Es3YitzcFQN079OjaMVmNmn5CEDYxNnnHm8dyQf+M75BrAJ3loaXFN8yD/Y
	 52IIFd94nlg0l5wrckViSTXmvdSrzY5trdj/2Tvtb5XVkFpt+CoA49G81xd/GXeB1M
	 VNgj+n6olgWcA==
Message-ID: <sashiko-outbox-280298@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-net mptcp-next v5 1/7] mptcp: pm: kernel: no endp
 used before fully estab
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261220-mptcp-reset-mpj-early-v5-1-cfe29618da22@kernel.org>
References: <20261220-mptcp-reset-mpj-early-v5-0-cfe29618da22@kernel.org>
 <20261220-mptcp-reset-mpj-early-v5-1-cfe29618da22@kernel.org>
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
Date: Sun, 20 Dec 2026 11:17:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mptcp: use mptcp_is_fully_established() in
  mptcp_pm_nl_add_addr_received()
--

commit bf8e68077d18f160ef84345bbb86474740ac313b
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

mptcp: pm: kernel: no endp used before fully estab

This commit adds an early return in mptcp_pm_nl_add_addr_received() when
msk->fully_established is not set, so endpoints are not marked as used
before subflows can be created.

> diff --git a/net/mptcp/pm_kernel.c b/net/mptcp/pm_kernel.c
> index 47c6ccb0a29e4..95810e835b6fb 100644
> --- a/net/mptcp/pm_kernel.c
> +++ b/net/mptcp/pm_kernel.c
> @@ -675,6 +675,11 @@ static void mptcp_pm_nl_add_addr_received(struct mpt=
cp_sock *msk)
>  	remote =3D msk->pm.remote;
>  	mptcp_pm_announce_addr(msk, &remote, true);
>  	mptcp_pm_addr_send_ack(msk);
> +
> +	/* No subflows can be created yet: don't mark endpoints as used */
> +	if (!READ_ONCE(msk->fully_established))
> +		return;

[Severity: Medium]
Should this check mptcp_is_fully_established(sk) instead of
READ_ONCE(msk->fully_established)?

__mptcp_subflow_connect() gates subflow creation on
mptcp_is_fully_established(sk), which also requires
inet_sk_state_load(sk) =3D=3D TCP_ESTABLISHED (the same check used in
mptcp_pm_create_subflow_or_signal_addr()).

When msk->fully_established is true while sk->sk_state is not
TCP_ESTABLISHED, fill_local_addresses_vec() still clears bits in
msk->pm.id_avail_bitmap and increments msk->pm.local_addr_used, and
__mptcp_subflow_connect() then fails with -ENOTCONN without restoring them:

mptcp_worker()                    softirq
lock_sock(sk)  /* TCP_SYN_SENT */
                                  subflow_finish_connect()
                                    mptcp_propagate_state()
                                      set MPTCP_SYNC_STATE
                                  check_fully_established()
                                    msk->fully_established =3D true
                                    queue ADD_ADDR_RECEIVED
mptcp_pm_nl_add_addr_received()
  fill_local_addresses_vec()
  __mptcp_subflow_connect()  <-- -ENOTCONN (still TCP_SYN_SENT)
release_sock(sk)
  __mptcp_sync_state(..., TCP_ESTABLISHED)

Those endpoints remain permanently unavailable once the connection reaches
TCP_ESTABLISHED.  The same mismatch also occurs in half-closed or closing
states where msk->fully_established stays true.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-mptcp-rese=
t-mpj-early-v5-0-cfe29618da22@kernel.org?part=3D1
