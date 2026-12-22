Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797944109;
	b=n2uun6HHvveEWs3SGxjV2fD2+Y5DA6Omi03LS6nRfdel6j9CaffeObecfy2TfVUCNNXv
	 RZv4gU7YTUhtVz+H1pE/S71u7/FSi7DChvlhH24BggvOqYeig/yNNg9UQ+wOKXCyJpsF5
	 94Qc8etH/vnWkLRjDOFj6uydecitHN9vfuAo2NO7/kc5llgUa0kAgsNsgItO4QWTyPMEO
	 h0NScNnNAYFvsvNWA8BKjrP0rZTRp7SdqYdjC04bjIgSL78cqBNKyhecdA3Ipc+YVhKo7
	 0KmCP4qsbj3njJ6qdyH+wXiNMQyKLfqkXersJGE1suVA8V/sO57EiVky3f/GiGuPxvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944109;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5sLiBlYklPjg5jVIKcL6I3LDL5DpwdJ0j8MUyCTWZF4=;
	b=hm03EAQLOl3F2QifbQlO+QDIMiUQYDz76f/KO5Kcr5O/cLGaH/U6mDMewYkl7E7FXUnJ
	 NWEmFgnC1DLmeLq8W5JKKYodW2xfynHbaUYiwoKICiiBMPAFzEe56jDtiPmwTw8iyjjxs
	 MwL3Oifur9MYVE8476Ly3zJAK+xnbMjA+xuoigwAY39amG42jVsAq1Nl4h8RPqEXFWNXa
	 D+Hq9xDNeDglPNB6wE36UkHfPpgtUkSTRLkgxKuzzVNlPCFsZzfR6yDEyNhjvyoMtlDY+
	 JAAwolGFTVuUKecmmbHS0fl79T6m3loazoIw/caYSy6LXAfMRwO/cgYpvqFQFbvdHKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mZyGo6xm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC3FD606A333
	for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 12:55:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mZyGo6xm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B1B81F000D9;
	Tue, 22 Dec 2026 12:55:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797944109;
	bh=5sLiBlYklPjg5jVIKcL6I3LDL5DpwdJ0j8MUyCTWZF4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=mZyGo6xmn45+kCQuaOxKUjs+913PUFFKvsg1CkAM1uGd5FZfhqfoTjcWebtR3Knqr
	 uxFkjsrHgZwW6AmC+qxyeaK2WUvUGHVeJ+8rIPjqMexf/DlPw5m6f0N85PMe/a3Gh+
	 zf078cMARm14wA7vp1K6gr4nFR+5+IKrim7fNGhJBFvMFYYwkYRVPzfU8voWEOzFcu
	 E9aXfEJ7FIRRCgWunILSoR54efa/9k6MnHdg2ID8FUBhLzY6qh6TvM6d8EN9RxvFb8
	 XWiPNQbAR9cmbBhDfc+fkaF2TQ4eycPeuy0HerVdUBK2wsxk7DtJcIXthurdnSiIk5
	 5vH4+05M3v1/Q==
Message-ID: <sashiko-outbox-284320@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-net 09/13] mptcp: detach refused MP_JOIN subflows
 from the socket
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261222-mptcp-cmason-fixes-extract1-v1-9-1869f51c504b@kernel.org>
References: <20261222-mptcp-cmason-fixes-extract1-v1-0-1869f51c504b@kernel.org>
 <20261222-mptcp-cmason-fixes-extract1-v1-9-1869f51c504b@kernel.org>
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
Date: Tue, 22 Dec 2026 12:55:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mptcp: plain assignment to __rcu ssk->sk_wq in
  __mptcp_flush_join_list()
--

commit b5b926edee05f7c09af1776a0cb33239013dc1c4
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

mptcp: detach refused MP_JOIN subflows from the socket

This commit detaches refused passive MP_JOIN subflows from the parent
socket in __mptcp_flush_join_list() by clearing sk_socket and sk_wq
before resetting the subflow.

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index ea68d63644de3..92bd78e5575d5 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c
> @@ -1127,8 +1127,14 @@ static void __mptcp_flush_join_list(struct sock *s=
k, struct list_head *join_list
>  		bool slow =3D lock_sock_fast(ssk);
> =20
>  		list_move_tail(&subflow->node, &msk->conn_list);
> -		if (!__mptcp_finish_join(msk, ssk))
> +		if (!__mptcp_finish_join(msk, ssk)) {
> +			/* grafted when queued: not orphaned by close() */
> +			write_lock_bh(&ssk->sk_callback_lock);
> +			sk_set_socket(ssk, NULL);
> +			ssk->sk_wq =3D NULL;
> +			write_unlock_bh(&ssk->sk_callback_lock);
>  			mptcp_subflow_reset(ssk);
> +		}

[Severity: Low]
Should ssk->sk_wq be cleared with RCU_INIT_POINTER(ssk->sk_wq, NULL)
instead of a plain assignment?

sk_wq is an __rcu pointer read locklessly with rcu_dereference() in
callbacks such as __subflow_state_change().  A plain store violates the
RCU API and can trigger a KCSAN data race; sock_orphan() uses
RCU_INIT_POINTER() for the same detach sequence.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-mptcp-cmas=
on-fixes-extract1-v1-0-1869f51c504b@kernel.org?part=3D9
