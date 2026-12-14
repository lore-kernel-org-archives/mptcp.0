Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274095;
	b=DZmilElEgvtB6BXmLPuOJXB27Zi3P5krHyGcGJBqvDkGMpeXjWjXrjve+yTGeOfCHbrw
	 3hLAr6wd4REl6cgMygNM/K+GZBGr+BY67LDP7+bkErH5Mq1Vl5N+prN7S9DFZ7goNxFNo
	 fDS193SJR8AIRXbEKYqfDPLuKDapy5XtIPP3Sh1Q8QDcOm1ueMYv3qoaBsxDFuTNOH1GF
	 ZXslPExwIbXqDfN3+AanGLfzaLzZK9GRTtpuLZEKkbO3MN2v2tEbqBEQsFJSYbxPO9GPC
	 z9q73ZYiGAPx6Eii0t+KOlx/HK4BX44gFq/RrRyUOQB+CsHFzM1f9qJTPKYk03zgOZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274095;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ChtKhW9VctJvsgWZPHcPAOL2cyQCHfw991Pf9k58cMU=;
	b=OzRTayWixn9g9NcgIgV4sXWSLrHX8wFyUyuE8e7dA0PZ53Tx+qaerhMj/j6wR8+Mc12N
	 vpT4Hs5pWtJ5k5t35BJpTQXA4g8OotlzBgxGevr8cE2f8OSgmiVeaq09H9scG5RiNwleM
	 NdaOVNYvViLHlxVcBMa2GQMjDKCNRyeBOEJrzmtZa4UZZZjXlhjRljjhTBEZjTLUeYikW
	 Q90MYJJ5mL4de/cSkxtey69E+4hDSEekO8vPwb33VLi6aBaCCe/cLOP6FUSjJg9D9mHTI
	 4atAm2ADN5c8/Bew6o2pPTvu+s8q7i7yjZ58Y7XGIW89yABV96wcx0PRioEuXz6hhEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f+5kg6ds;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FD0A606A31D;
	Mon, 14 Dec 2026 18:48:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f+5kg6ds
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3251A1F00936;
	Mon, 14 Dec 2026 18:48:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797274095;
	bh=ChtKhW9VctJvsgWZPHcPAOL2cyQCHfw991Pf9k58cMU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=f+5kg6dsHobfPWS+piuS5ARMZ97TFqUvZAGTnJxCy6z0c3QP3RtWZ/yZuuuHTnnJf
	 Hof1pIw8qwilWb0rsxrsvhqPvFNb6m40d7xpnwiZA1nc/F701xnJvtyHIf+NeKNbpx
	 xTIQMhf1OqgWuRWT1Z9dDX01aX719P1iEoWTHe3Yz01llnGm2u2M7NYXYm+o6dincL
	 LDKdbPpgFR5f2n/CGe8+wTki2akpWioJeRcZCw8YyyBl4w7QfoIoZ7iyNAoE/AL/z4
	 KUd+7L+pgd4PIxyYr8M12hkwPOQzYhGt8tb1NxNPN/tUfjDyKPvqraBF6yvg/svsBv
	 ReTg6bj7MFQWQ==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Mon, 14 Dec 2026 19:47:16 +0100
Subject: [PATCH net-next 06/13] mptcp: count a listener once when listen()
 is called again
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-net-next-mptcp-misc-non-urgent-fixes-7-5-v1-6-93da7d8d2e37@kernel.org>
References: <20261214-net-next-mptcp-misc-non-urgent-fixes-7-5-v1-0-93da7d8d2e37@kernel.org>
In-Reply-To: <20261214-net-next-mptcp-misc-non-urgent-fixes-7-5-v1-0-93da7d8d2e37@kernel.org>
To: Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Florian Westphal <fw@strlen.de>
Cc: netdev@vger.kernel.org, mptcp@lists.linux.dev, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2710; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=ei1H+Vg+kUQ5Q+xWkJRObf9GnmxI6D2LhFcBppju17Y=;
 b=kA0DAAoWfCLwwvNHCpcByyZiAGsgOdbIwf8YVW2qNjXwBNHawGWa1Xky4IMcvyJ6Ntwl17vGe
 4h1BAAWCgAdFiEEG4ZZb5nneg10Sk44fCLwwvNHCpcFAmsgOdYACgkQfCLwwvNHCpcx3AD9FXA2
 x9iMsL4hhfHIRY8Sw3OIZhXQuGbVKqQjboCEMbAA/Av59Rcehf5GbCBlvD/lSzoUHksvTHv6yJS
 BtF2xkbgC
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

listen() on a listening MPTCP socket only updates its backlog, as with
TCP. But mptcp_listen() then counts this socket once more in the
"sockets" column of the MPTCP or MPTCPv6 row of /proc/net/protocols, and
sends a new MPTCP_EVENT_LISTENER_CREATED event, while only one decrement
and one MPTCP_EVENT_LISTENER_CLOSED event are done when it is closed.
Each extra listen() call then leaves the counter one above the number of
MPTCP sockets in use, for the lifetime of the netns, and a userspace
path manager can see two listeners created for one closed.

With TCP, the socket is only counted when it is hashed, which is not
done again for a listening socket.

The fix used here is to only count the socket, and send the event, if it
was not already listening.

This issue has been found by an AI code review agent, while reviewing a
similar fix, and confirmed with a new Packetdrill test, and with a
script calling listen() twice. Without this patch:

  listen_listen.pkt:12: error executing `test $(awk '/^MPTCP/ { n += $3 } END { print n }' /proc/net/protocols) -eq 1` command: non-zero status 1

  inuse: relisten: listening: 2 (expected 1)
  inuse: relisten: closed: 1 (expected 0)

The extra event comes from the commit below, and the extra count from
commit c558246ee73e ("mptcp: add statistics for mptcp socket in use"),
which is in all the stable versions having the commit below.

Fixes: f8c9dfbd875b ("mptcp: add pm listener events")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
 net/mptcp/protocol.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 510e6b02d448..aa4472ff5213 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -4447,6 +4447,7 @@ static int mptcp_listen(struct socket *sock, int backlog)
 	struct mptcp_sock *msk = mptcp_sk(sock->sk);
 	struct sock *sk = sock->sk;
 	struct sock *ssk;
+	bool listening;
 	int err;
 
 	pr_debug("msk=%p\n", msk);
@@ -4463,6 +4464,7 @@ static int mptcp_listen(struct socket *sock, int backlog)
 		goto unlock;
 	}
 
+	listening = sk->sk_state == TCP_LISTEN;
 	set_bit(MPTCP_RTX_ENABLED, &msk->flags);
 	mptcp_set_state(sk, TCP_LISTEN);
 	sock_set_flag(sk, SOCK_RCU_FREE);
@@ -4477,7 +4479,8 @@ static int mptcp_listen(struct socket *sock, int backlog)
 	release_sock(ssk);
 	mptcp_set_state(sk, inet_sk_state_load(ssk));
 
-	if (!err) {
+	/* only the backlog changes when listening already */
+	if (!err && !listening) {
 		sock_prot_inuse_add(sock_net(sk), sk->sk_prot, 1);
 		mptcp_copy_inaddrs(sk, ssk);
 		mptcp_event_pm_listener(ssk, MPTCP_EVENT_LISTENER_CREATED);

-- 
2.55.0

