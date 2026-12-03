Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269822;
	b=04Z3yW013pEu4zQLV1ppnfOtzxqkVwQ9jyH/EM55n1Kix7kSrH8z+boergCFhQaZ84Pb
	 6YHc+T0OyG6PuN5/wOFMRlxkA33o8ozLUiUo7tG6xWDxSqqTWLEVPIP82v1QsITbNzfQQ
	 6EH3HyB8+TV3elvemWGt/dE28b/iR3PSa1ncynjXmWnQJTYPcBpkZSueKsnQ4NEvpJaGZ
	 1gbBXnseqUVXsf3TMgeVjVnLb7G8kucalJY/SYmKFJtfuzK6SvVXw47yYeb8q24FzwOua
	 wbyvnBcKwAOlsORHktodPm+JU6RaWFczlGDb3MaSc97T3lW4ONcyBqp38/sRqlmlb8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269822;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=tCfoDl+ICnp3lDskGjghv0qVEpj6az967hC8olvZsBA=;
	b=p2xQddjSH0eO0bVKvB9lCqw8fz0LePrtboTJo/4QrJviyYzmnhQME/K1hSxO1Wxk02Pa
	 myTGFNUJPxliQrXIa+mqpHyzeuTyQIc+CPpvJ2G8Ly/+MzWNAV1shgcyTDA/qlcLZYea5
	 bfGxHYoZ4qAvnuj7hnaHeQzpirkQGv1qHKnGL9RGwZlZQAgrHbWCjlAe9oTY7mJhziTPK
	 8zkz6kRApXxVq5ettLmJOJtLrGQtMWIcIC+swBINfw+/62evRpyXfpA/JZ2anOE3ELebt
	 G1cfwDhGu2oKNAr/OfpDIkUqsMF4GnJg99mtu1piTbPAJGSW1Rq4pJRc00TuX9H8avA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="l0sv/eQx";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D110606A32D
	for <mptcp@lists.linux.dev>; Thu,  3 Dec 2026 03:50:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l0sv/eQx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64C671F00896
	for <mptcp@lists.linux.dev>; Thu,  3 Dec 2026 03:50:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796269822;
	bh=tCfoDl+ICnp3lDskGjghv0qVEpj6az967hC8olvZsBA=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=l0sv/eQxNewhPoaWAlGasNGKurSa8jdpsswE9RSm+okQ8UmQQ2VqIhm/rvtTqFqua
	 J8dCrGOFANv/Px+A547dN6ehWx//oIlNEDNXSaNqSZ68YAs9jQMvIyENfG8NcPY+wQ
	 m2FFqY7spuut9RpzJXxBdPDC4psCu3QbxeBXKz64h+QJ6b3ppJaoWH1ZlPljPaxS/L
	 J+X676gAuns+GEQL0TX2s4FVZJXRnYGj4kKiPkBWwTiGbW4f7yeC4iQlxpkRPASFZe
	 8nQkY9N0MeEe4Edw3DftVV/+N+7aS+G2Kqf4wC2H57PZ8oRPxgrsTM4E6UQD85JR5y
	 wPZnmPtfX+8BA==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v9 4/4] mptcp: update mptcp_check_readable
Date: Thu,  3 Dec 2026 11:50:11 +0800
Message-ID: <38145f167d4d164be206010508a46ba75549fe16.1796269554.git.tanggeliang@kylinos.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796269554.git.tanggeliang@kylinos.cn>
References: <cover.1796269554.git.tanggeliang@kylinos.cn>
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
index 95be185dad75..164dfeee8669 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -3736,9 +3736,11 @@ void __mptcp_unaccepted_force_close(struct sock *sk)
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
@@ -4866,7 +4868,8 @@ static __poll_t mptcp_poll(struct file *file, struct socket *sock,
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

