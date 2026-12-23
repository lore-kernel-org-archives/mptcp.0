Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798025151;
	b=1X27JNvEqGt4ITx1nXokw+sILyuI7nvd+c2221x1KP99ILctARw736vMYRXvzu4Wg7AM
	 8wgsocZKdCxC3yGMy8kvip68ROMGWRXYw7SgyicL8RN3A8JONEHDg+7DNsMFru3ZE1uo1
	 /AnBryIpGGkCFFa7ZUF5aVi5FTEOd04hAcOIGZXAslGzyeTegVXNjnFb82364BsUkjz8o
	 fe2vhnHUBdQ/XPU/eBPUouEdjFD75uRmjVnBD8L9UFihNhAEAg/5gnKNgbMZAhEW2OAuU
	 4eHBiZ8wAUpH2IdE2rS4cTIwnpmA+nBPX1DdHLQYLMEOg+I0aEGNI7HwoFa7G7YKnZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798025151;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Bi4soNIKE7ObrLom9VLklmV0vLfDpTlH43dhVhS73oY=;
	b=0FnX1e49s2Eo3GoIodoJ5c0YhAJC02exbsKDhVc1cvjoYLzywyPkP3/30FtIa5svJF7k
	 zUh+0QufhtZTp13/8m2G5HilZHB09tbv6e8Qq4ycj6qiQcpsIV8dmi+laW5XX1wyZii+V
	 4sU0MmCwW1Hfm+LjToEG8u0sb+uNa6pMUuuukXf0TmheEIrBpYaDJU8pwQJIqRwaa8TQE
	 AIMYc9hjGJd43v7OLBBprZalSLL27cFt2qUtrlvE8pgJNWsbc2qb/meOe21GEsEd+oktL
	 dMkmDbtf0kMvzPK4SqpGLhzoj3pXXywTM6Ax6pTOvBedaw7Kl4MrLZq5qN0HW2WhFzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BjaiyziS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8B7E606A333
	for <mptcp@lists.linux.dev>; Wed, 23 Dec 2026 11:25:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BjaiyziS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81AF71F000DB;
	Wed, 23 Dec 2026 11:25:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798025151;
	bh=Bi4soNIKE7ObrLom9VLklmV0vLfDpTlH43dhVhS73oY=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=BjaiyziSbgEVfghwpX2E76vvcHmuym6BxzqYS/4ur7RUMYsgGm9q7JlLO7KSLYrr5
	 u2DFHkDvouDA12F1FnV0nPGSFcd98/8WUWmffA1fm5EXS0Y3pVtCjjoqVP5zJHPjW9
	 R0Rw0u977r5/sQlWMKciWZpAcjuW2+tyXOSVS3L5EneuTcTs/BrGjIYlCmc8v4gl0S
	 shwTLzRvOMORaucZLdZDrbGJ5Dcl1MUEttkrvDCD3Oj2wJdnmfapynXEOolC86RnNT
	 hfnsg+LZr/PRTuE+vZah0wi/MV/pSWpIOvDu2hZURs6JoQhUuVZMsbY+HBVrHtKE7T
	 0f+YzeDeldtCw==
Message-ID: <sashiko-outbox-285979@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next v7 8/9] mptcp: pm: kernel: no RM_ADDR after a
 disconnect
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261223-mptcp-reset-mpj-early-v7-8-b2675bf64324@kernel.org>
References: <20261223-mptcp-reset-mpj-early-v7-0-b2675bf64324@kernel.org>
 <20261223-mptcp-reset-mpj-early-v7-8-b2675bf64324@kernel.org>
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
Date: Wed, 23 Dec 2026 11:25:51 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mptcp: missing zero-token check in post-lock remove loop
  guards
--

commit d71561b264c6dbdceae3bbed8e1b99a78e6bf012
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

mptcp: pm: kernel: no RM_ADDR after a disconnect

This commit snapshots msk->token before taking the socket lock in
mptcp_nl_remove_subflow_and_signal_addr() and
mptcp_nl_remove_id_zero_address(), then re-checks msk->fully_established and
msk->token after lock_sock() to skip sockets disconnected or reused in the
meantime.

> diff --git a/net/mptcp/pm_kernel.c b/net/mptcp/pm_kernel.c
> index 3c8659043415e..29dc256cf118a 100644
> --- a/net/mptcp/pm_kernel.c
> +++ b/net/mptcp/pm_kernel.c
> @@ -1137,6 +1137,7 @@ static int mptcp_nl_remove_subflow_and_signal_addr(=
struct net *net,
> =20
>  	while ((msk =3D mptcp_token_iter_next(net, &s_slot, &s_num)) !=3D NULL)=
 {
>  		struct sock *sk =3D (struct sock *)msk;
> +		u32 token =3D READ_ONCE(msk->token);
>  		bool remove_subflow;
> =20
>  		if (!READ_ONCE(msk->fully_established) ||
> @@ -1144,6 +1145,10 @@ static int mptcp_nl_remove_subflow_and_signal_addr=
(struct net *net,
>  			goto next;
> =20
>  		lock_sock(sk);
> +		/* disconnected in the meantime: not for the next connection */
> +		if (!READ_ONCE(msk->fully_established) || token !=3D msk->token)
> +			goto unlock;
> +
>  		remove_subflow =3D mptcp_pm_has_subflow_saddr(msk, addr);
>  		mptcp_pm_remove_announced(msk, addr, remove_subflow &&
>  					  !(entry->flags & MPTCP_PM_ADDR_FLAG_IMPLICIT));

[Severity: Medium]
Can token =3D=3D 0 bypass this post-lock check when msk->token is cleared b=
efore
READ_ONCE(msk->token)?

mptcp_token_destroy() writes 0 into msk->token, and both
mptcp_check_fastclose() and mptcp_destroy_common() call it without clearing
msk->fully_established:

CPU0                              CPU1
mptcp_token_iter_next()
  /* pins sk before unhash */
                                  mptcp_check_fastclose()
                                    mptcp_token_destroy(msk)
                                      WRITE_ONCE(msk->token, 0)
token =3D READ_ONCE(msk->token)
  /* token =3D=3D 0 */
lock_sock(sk)
if (... || token !=3D msk->token)   <-- 0 !=3D 0 is false, guard bypassed

The loop then queues RM_ADDR and mutates PM state on a fastclosed TCP_CLOSE
or already-destroyed socket.  If the socket is also disconnected, switched
to userspace PM, reconnected, and fastclosed again before lock_sock(sk),
0 =3D=3D 0 passes across the disconnect and triggers
WARN_ON_ONCE(msk->pm.local_addr_used =3D=3D 0) in
__mark_subflow_endp_available().

Rejecting !token here and in the matching guard in
mptcp_nl_remove_id_zero_address() would close this bypass.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-mptcp-rese=
t-mpj-early-v7-0-b2675bf64324@kernel.org?part=3D8
