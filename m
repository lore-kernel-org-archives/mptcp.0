Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819373;
	b=qcNPGydzWdZbyzgZQ4b7ERmAoWHeHTZlKC5weTTMHzuAS6okGWCIrV2uVPSCM7+gDtsb
	 M6z8HgX+xADKwqeKnukwT09jF1NDGeyTqW1mCB6LUE1dz/ifcQMhy5ImG6xB7A0jiCSd0
	 8GmRmxzXgU+3hgRxWOsxs88rHFa4WJmUVMrKgGrNjipYbKe+FjYmPkS1zSq2it/VtpIQe
	 lIkUKegdNYPedHtgmDpXY1argrwbmwBGpwToO1tfEUD4nCgOk0P6Bm59sdVdxiD+ma7hR
	 QX90wPt5iDVX7b2tgkLHeXiFCG0cTYbZ0JEunQA4P6cXlY1KFD+D7VOB2WfEP7QkzlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819373;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=H1zAi9YYh4Bl2aGy8cJAjbvoHgnvas+nZdZjqmHWink=;
	b=1yIr7C9BxoHM+nuHXq77eZ2TUiwRTiFLTSuoG3w6AyKb9oqeLB1GxUmJ+Z/+BFcTru2+
	 +A0oNqujPzd9nfdLEt6mXvH0/Z4bWYf5kYNOg3tCsUmFQNol/oyu+mZmrN742vWN1hJGv
	 QZ9VhjLBAh4GxGiwMHNle7jg8jCTbIryA4Rg4pQvtWA+HwgNUcZzefWrO6h1lPbL+obKY
	 jCa5Rbk4lcllju2Ceqo4iyzvwd7aFddP6M/KakXBBDj8qR7lnp1cPVXH+3ZzdeWYfJR3j
	 gZinA8eekdE5Gez4rCooZ4PusfiB+MBijEj999up1y55lhi3RVXvsOFHoBMe4szSuBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FQCHy1tw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B983B606A339;
	Wed,  9 Dec 2026 12:29:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FQCHy1tw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64E091F00A13;
	Wed,  9 Dec 2026 12:29:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796819373;
	bh=H1zAi9YYh4Bl2aGy8cJAjbvoHgnvas+nZdZjqmHWink=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=FQCHy1twica4/5gw6vr9+w5eQD84y87aI/67pAtRRxsVAkDHDIPipTLK1N4XNXEDq
	 i49tvsN7weSLSfOcThAPc6HdTgqzjWkW9PubuhYxwDduMFFXmj8z5kP6NQqOeoBg4O
	 iY+lv4QaDtt2vAp1asu/FOfWq1GT7GLK7u+aVXm/vADfs4bmPYh2ZzCcV3sFFsM6rq
	 ejYx/XbE92FXTrgHiOKoZrcGrx6cp1BscJazfVfz1BH0k4IUYAINmG0joXDd45FYaA
	 0gJ7tvuyaN6hWuIlN0cdD+KXDFIe6N79uaLX8MUE5OIWNvC6FUhn2RE8wm1JK6YGCs
	 4rGZP9mQirgJw==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 09 Dec 2026 13:28:49 +0100
Subject: [PATCH net 3/9] mptcp: start close timeout on initial sf shutdown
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
Message-Id: <20261209-net-mptcp-misc-fixes-7-4-rc8-v1-3-60e7d20d3bb6@kernel.org>
References: <20261209-net-mptcp-misc-fixes-7-4-rc8-v1-0-60e7d20d3bb6@kernel.org>
In-Reply-To: <20261209-net-mptcp-misc-fixes-7-4-rc8-v1-0-60e7d20d3bb6@kernel.org>
To: Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Florian Westphal <fw@strlen.de>
Cc: netdev@vger.kernel.org, mptcp@lists.linux.dev, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2235; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=PuvyroHwUmyb4ZnqyfDl4HtdurgfXo59XGKH3mRceNg=;
 b=kA0DAAoWfCLwwvNHCpcByyZiAGsZSZfI5/wthhDPRi0F+1X6I958kRnWBgFyeeZxXMLg5F53m
 Ih1BAAWCgAdFiEEG4ZZb5nneg10Sk44fCLwwvNHCpcFAmsZSZcACgkQfCLwwvNHCpeyZQEA8NOl
 5Rc1mAVsTyhN+WYkVj0fye1+e2xazec0aelHTGoBAM7hG+uTPKCtAOJqG6xxK3sETqUjiSo78OC
 z+yyEsAIO
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

When the initial subflow is closed while it is not in TCP_CLOSE, e.g.
after a FIN without DATA_FIN from the peer, it is only shut down, and
stays in the connection list. The check for an MPTCP socket without
subflows then missed it: it only looks for an initial subflow in
TCP_CLOSE, and when this subflow reaches this state later on,
mptcp_close_ssk() ignores it, as it has already been processed. A
socket still owned by the application then stayed without any usable
subflow, without close timeout nor error, and with blocked send() or
recv() calls, for good.

When only this shut down initial subflow remains, start the close
timeout, if it is not running yet.

This issue has been found by an AI code review agent, while reviewing a
similar fix, and also reported by Sashiko. It has been confirmed with a
new Packetdrill test: the peer closes the only subflow with a FIN,
without DATA_FIN. Without this patch, send() stayed blocked:

  subflow_fin_blocked_send.pkt:26: runtime error: exiting while a blocking system call is in progress

The check only looks at TCP_CLOSE since the commit below, and
mptcp_close_ssk() ignores this subflow in this state since commit
d82809b6c5f2 ("mptcp: avoid duplicated SUB_CLOSED events"), which is in
all the stable versions having the commit below.

Fixes: 27e5ccc2d5a5 ("mptcp: fix dangling connection hang-up")
Cc: stable@vger.kernel.org
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
 net/mptcp/protocol.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 5493f8ec7f31..79fcebefcea5 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -2756,6 +2756,14 @@ static void __mptcp_close_ssk(struct sock *sk, struct sock *ssk,
 		} else {
 			mptcp_start_tout_timer(sk);
 		}
+	} else if (list_is_singular(&msk->conn_list) && msk->first &&
+		   mptcp_subflow_ctx(msk->first)->closing &&
+		   !inet_csk(sk)->icsk_mtup.probe_timestamp &&
+		   sk->sk_state != TCP_CLOSE) {
+		/* The initial subflow has only been shut down, and its later
+		 * close will be ignored: start the close timeout now.
+		 */
+		mptcp_start_tout_timer(sk);
 	}
 }
 

-- 
2.55.0

