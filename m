Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798584701;
	b=wVQCFr5FlneKBoO0UiLwofbBh7kD00jQxK2BD6X9INPluHbs5vIJfUTi9zjEEogCF/kH
	 9H2u1+bNOvqxiBdhdEDN6VIndqTmYR5S1Tdwo1SRu5ppwTbx9yynzHg7yk0p3BUgV7uPN
	 EcRkFNqqzP5wJWZ9oUbmVo9hwqSmeubZCy9yqlq9ieINlefxVWLG1QBb+dyNE8foSTI87
	 XR5gUFdRzBg0eLYotSPrqBZ4q+UqmEYDK924gERjLdWt7d7gbTAvB1uBAkmpIpUg8SxhP
	 JVbeZvYZXyyFV9N10At2+AMzVbO7f0mCMBgkYgqo0ZunF/1rrmq97/9U9gTd+nhNwpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798584701;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ap+7F0p6bt7w+v6rGLTXcSPYeL82F3rZjfjvZQ5z18Y=;
	b=YGnuCgzuFr0vwNwrIptUr1IWJurlK1u53h7dfixRN/slGuosvmc7vRFeUn/pARnKhwN9
	 yi0zL3Nf2LmRfsd3iqAlm8seU4mawKJkjN6uSkzpuCklhN+2qBSdzI4ct16qxRu4DH+Gn
	 pq3+Wlwih7Av9kb4v/xshn6vcT676JiMuYrz+nLll5Nnlts268Nz9wjUTNYQz7kN1ekqH
	 2RVQeiFT5A6W2J1kKLCc8JDcEYW/8pHwj937BsBd+hZf/KoTcnlFMK5IRtMevdc3qqsPg
	 SmywaCHYmC8c9WDsYtOWNPMViharRilNeHASOj+TWBUE7bmR+mGwiUBfoTJkyVePVBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kFfH7iKg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03CE9606A31F;
	Tue, 29 Dec 2026 22:51:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kFfH7iKg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6AD2A1F000D9;
	Tue, 29 Dec 2026 22:51:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798584700;
	bh=ap+7F0p6bt7w+v6rGLTXcSPYeL82F3rZjfjvZQ5z18Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=kFfH7iKgBRfqhLm/Gxyvxk0kWvmok/1H3NBLVNo3h8xZFazWsqArwi+947lNzRjzt
	 wnx7tViXgkaaoxhqpklFwSgzRCtX0EZJERXU3kJ6I5/lv4wlG7TLygNlefI5BQXwXB
	 JRCqB9qwK7EsxDqNe3Xv8nb+4cRJ73hl+JW5dDhoijZZOcxZAKkl1PLGno/XFPnzEx
	 Mpp9UlY98FTcpwOrZzme7uE8QM3PSp6cFP50t6pQXkzSbyWZgxH71mtfNwtrFltNeL
	 LMMm/eO89cWM6Eyn9pqCx1zntKPvClK5TKz/SVSlpbhhqnStDWBmlNMqZ8UtosswBA
	 T7BuRoJs2LJVw==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Tue, 29 Dec 2026 23:51:05 +0100
Subject: [PATCH net 2/4] tcp: ulp: fix torn ops when cloning a listener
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
Message-Id: <20261229-net-tcp-ulp-listener-v1-2-ef9578898453@kernel.org>
References: <20261229-net-tcp-ulp-listener-v1-0-ef9578898453@kernel.org>
In-Reply-To: <20261229-net-tcp-ulp-listener-v1-0-ef9578898453@kernel.org>
To: Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Neal Cardwell <ncardwell@google.com>, Kuniyuki Iwashima <kuniyu@google.com>, 
 Florian Westphal <fw@strlen.de>
Cc: netdev@vger.kernel.org, mptcp@lists.linux.dev, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3508; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=A/4zEW5vRMEwZ0ziX8YSZlUnew9WchMsGYTQFA4sF4M=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJNLPPzMnjX1p1a0RRbWCqwSoi5ecKf3/ce7d8/d4KWc
 dAt5gM5HaUsDGJcDLJiiizSbZH5M59X8ZZ4+VnAzGFlAhnCwMUpABN5YM7I8LCUWXtz8H22hndd
 Lr73N1tu36XlcUa1+H7+CzntviUSPAz/lFbYhKgt3LFA+0NKnZTwi8u9fxfKrd7CKnur9WLNtAm
 H+QA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

When accepting a connection, the listener is cloned without its lock: it
can be closed at the same time. Its ULP is then released, and the
pointer to the ULP ops is cleared. If this happens during the copy, the
new socket can get only one half of this pointer: the copied area is not
aligned on 8 bytes. The kernel then crashes when using it to clone the
ULP.

To fix this, read this pointer from the listener again, in one go. If it
was not set, don't do that: a former listener can get a ULP that cannot
be cloned, e.g. espintcp. This other race is fixed by the next commit.

Only the MPTCP listeners are affected here, even with plain TCP clients:
the other ULPs cannot be used with a listener. The previous commit
handles the case where the ULP has already been released.

This issue has been observed while testing another patch, by closing
MPTCP listeners in a loop, while clients are connecting to them:

  BUG: unable to handle page fault for address: 0000000082875d78
  Oops: Oops: 0000 [#1] SMP NOPTI
  RIP: 0010:inet_csk_clone_lock (net/ipv4/inet_connection_sock.c:1201 net/ipv4/inet_connection_sock.c:1270)
  Call Trace:
   <IRQ>
   tcp_create_openreq_child (net/ipv4/tcp_minisocks.c:557)
   tcp_v4_syn_recv_sock (net/ipv4/tcp_ipv4.c:1740)
   subflow_syn_recv_sock (net/mptcp/subflow.c:934)
   tcp_check_req (net/ipv4/tcp_minisocks.c:942)
   tcp_v4_rcv (net/ipv4/tcp_ipv4.c:2228)
   (...)

Note for the backports: before commit 55250b83b02a ("inet: reduce
inet_csk_clone_lock() indent level"), in v6.15, inet_clone_ulp() was
called from a nested block: the new lines have to be added just before
this call, with one more tab.

Fixes: 1323059301c8 ("tcp, ulp: Add clone operation to tcp_ulp_ops")
Cc: stable@vger.kernel.org
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Note: SMC no longer uses a ULP in the stable versions either: "net/smc:
Introduce TCP ULP support" has been reverted there as well.

Note: no need for a WRITE_ONCE() when setting a ULP: with the next
patch, this is no longer done while the socket is being cloned.

Note: about the original sk_prot kept by the new subflow in some cases,
see the note in the previous patch: not new, and harmless.
---
 net/ipv4/inet_connection_sock.c | 3 +++
 net/ipv4/tcp_ulp.c              | 3 ++-
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/net/ipv4/inet_connection_sock.c b/net/ipv4/inet_connection_sock.c
index 7e1e8d3dc3a9..d4185f561d3b 100644
--- a/net/ipv4/inet_connection_sock.c
+++ b/net/ipv4/inet_connection_sock.c
@@ -1267,6 +1267,9 @@ struct sock *inet_csk_clone_lock(const struct sock *sk,
 	newicsk->unhashed_state = 0;
 	inet_sk_set_state(newsk, TCP_SYN_RECV);
 
+	/* a closing listener might have cleared its ops during the copy */
+	if (newicsk->icsk_ulp_ops)
+		newicsk->icsk_ulp_ops = READ_ONCE(inet_csk(sk)->icsk_ulp_ops);
 	inet_clone_ulp(req, newsk, priority);
 
 	security_inet_csk_clone(newsk, req);
diff --git a/net/ipv4/tcp_ulp.c b/net/ipv4/tcp_ulp.c
index b58045df101e..8bc0ec5b8a83 100644
--- a/net/ipv4/tcp_ulp.c
+++ b/net/ipv4/tcp_ulp.c
@@ -124,7 +124,8 @@ void tcp_cleanup_ulp(struct sock *sk)
 		icsk->icsk_ulp_ops->release(sk);
 	module_put(icsk->icsk_ulp_ops->owner);
 
-	icsk->icsk_ulp_ops = NULL;
+	/* Paired with READ_ONCE() in inet_csk_clone_lock() */
+	WRITE_ONCE(icsk->icsk_ulp_ops, NULL);
 }
 
 static int __tcp_set_ulp(struct sock *sk, const struct tcp_ulp_ops *ulp_ops)

-- 
2.55.0

