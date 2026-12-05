Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796455540;
	b=nNoxfNNM5SsvwzBLl0HGJO41b3+qxm4sfnMezsducEv/B0dIgUj2lqK34QJQtQ6K+boW
	 EEZHSOLEFc3+q4zOFtozJuaotUDv4JOyDxAIE1gNU0yn21K4uX8FLZmnTdKUD3dkC7aNF
	 OwUhsGxp+E7UcfQDVcUyrxGzl/4KDXIHyExIzwFE0nxRAN3w2AxO9+JuJ/Fks9JbVSPi9
	 smHhzjeg0RA1CwaIGzWBV6G9Ql3U/CPjCFI/7+iSzEVRD5tm+/sVGxL0Gd/Ys7DNAhUIW
	 WPqXHhkeZ0cqC9T6WLKjr4GlfR+CHBCWW95PByd1UKxPpp4lUoCANga+pBoMe4+XXeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796455540;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+UfucQMgLuYrtaftf/ICOcUI4xSPi+RcDv5R3qVr0rQ=;
	b=2IVG5+GnMNOw01T7hp7WYcKfPm3a9eW5yTObY/xM9l4Ap6imlFmfZTCIzG6ndVNdQ0Sz
	 pv8bWIFuwFMVdqzggujYkODxktYFKg2qKA1oSSIGlxO5x4axs7eflVnE0BafObZ5q6Li8
	 Ha0KNUMcRC7m5kit+kXBstbIS+viORX8WpRCayHRDI6rZBghcB2TIZyBxKxpXkYYE5ev+
	 8mpXtuDJGGwBag59+aGFBVceT+KIlpJsf6cM6c+lCFm4o7oLhSsZSRQPotgh6P03rA0U5
	 uBwrpgVVitASBqBTYz+w/wc+7+/gnxE8dDPMQ2GfR+tuQSnMQwXRU01/9XzzEhk3P8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=klNj++5w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A15E606A322
	for <mptcp@lists.linux.dev>; Sat,  5 Dec 2026 07:25:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=klNj++5w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 254E71F0092B
	for <mptcp@lists.linux.dev>; Sat,  5 Dec 2026 07:25:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796455540;
	bh=+UfucQMgLuYrtaftf/ICOcUI4xSPi+RcDv5R3qVr0rQ=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=klNj++5wMa4Vs+zuY/FMNGNrSD+Av8h+GuZELgg7kTx99YCg64x3XwWtAe5xA3ffI
	 dtmV6jEJtVt9GUVPsaG4GsW43mxhapp6hE2ifSzsdSAwSuXzcMVrBDnX8HRhJBPujl
	 NDrK+X7jK1ItW5pSUNdFSlX9WYFegI0qOiRJMbYqbSMcW4dktJXvoUE+kB0EUO/kB3
	 s2D96jVMEMunK474mKV/avIRNzgEnu3UyhOvKSDifKdZA9bJLMEyiMtx/vzS8wruQw
	 emP9sAoprtuPTJxEpOJsd5n+Vt6up8n60iZJ8Jh9pFz+hcNyb0YHZew5LxSmt9TrtQ
	 B1s7KFBRX9QoQ==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v12 4/4] mptcp: update mptcp_check_readable
Date: Sat,  5 Dec 2026 15:25:28 +0800
Message-ID: <09347859b82cdad8edf18742baf052fa12455e25.1796455402.git.tanggeliang@kylinos.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796455402.git.tanggeliang@kylinos.cn>
References: <cover.1796455402.git.tanggeliang@kylinos.cn>
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Gang Yan <yangang@kylinos.cn>

This patch makes mptcp_check_readable() aligned with TCP, and renames it to
mptcp_stream_is_readable(). It will be used in the case of KTLS, because
'prot' will be modified, tls_sw_sock_is_readable() is expected to be called
from prot->sock_is_readable().

Co-developed-by: Geliang Tang <geliang@kernel.org>
Signed-off-by: Geliang Tang <geliang@kernel.org>
Signed-off-by: Gang Yan <yangang@kylinos.cn>
---
 net/mptcp/protocol.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 55316766c63c..801048fd629c 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -3760,9 +3760,11 @@ void __mptcp_unaccepted_force_close(struct sock *sk)
 	__mptcp_destroy_sock(sk);
 }
 
-static __poll_t mptcp_check_readable(struct sock *sk)
+static bool mptcp_stream_is_readable(struct sock *sk)
 {
-	return mptcp_epollin_ready(sk) ? EPOLLIN | EPOLLRDNORM : 0;
+	if (mptcp_epollin_ready(sk))
+		return true;
+	return sk_is_readable(sk);
 }
 
 static void mptcp_check_listen_stop(struct sock *sk)
@@ -4890,7 +4892,8 @@ static __poll_t mptcp_poll(struct file *file, struct socket *sock,
 		mask |= EPOLLIN | EPOLLRDNORM | EPOLLRDHUP;
 
 	if (state != TCP_SYN_SENT && state != TCP_SYN_RECV) {
-		mask |= mptcp_check_readable(sk);
+		if (mptcp_stream_is_readable(sk))
+			mask |= EPOLLIN | EPOLLRDNORM;
 		if (shutdown & SEND_SHUTDOWN)
 			mask |= EPOLLOUT | EPOLLWRNORM;
 		else
-- 
2.55.0

