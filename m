Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796308342;
	b=ejXRBWDxEhASuZ4Zr056PYhvwQZRLAVDhY0Z+siiz/YWWraj3mUvOZChbmgwyt0Orx/6
	 LQhaorHQgLTq6tGjgX6d+ORDLpjvWIxiLj0mVref+g3/aIPoL9IJC2l1Nuv0U6+l3VscV
	 gAfhkylu+36BcfwxhfapnFc67+9yE7v2TpI7O2lcYg2axtEBDKlFuDFXRJIwbEzvsy+17
	 Qb7nW7KAPIMrE/YiJb3xMwpG4rD+cvmaNcYKnDyZWupw8n4mWykJBXzAm5NH45fx695Is
	 xQPFizWp7oTY5R/9iglk0FXwFh1dek/XfrbaAI0gOv31rJZfK2DuGRgUP9k0Q9xW5uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308342;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Qrw0DD3+9z6TK8Mjyj+bl6ixeFXddhAQubwIQrrycsY=;
	b=B5Qh2prcaIRCXolpLOnTrAG8VjyOyjLw/5bs2azfqo/WsZjcFXwCzrBc2X0ooJL/TcMS
	 zJMNfUy4Kl9u2kHtObhWpBYQNLFZ9rb+ibhGv6+B3gx0XO/d81YAwKXY5x61SaqE1F9G1
	 Ve39+rNWRrxZe7G8yYRtGGtR4zxU64tuNa2MNLm+n5mxabGQ1qn6bFiWqB8pPG3wL1wwp
	 uxm0vrN8QiFig6qQpH/JYhI+6utH0DE/PTwSoVmC060GiUwoh9VZx6qZS9qyOo1NVJvCt
	 pg2foZUCYFKFCrv+eGTUYehsR5RnSCy+093NDR2XfbzqS5cEzBc3tevbHlBb680RDAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eZCWD2Ky;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEAAD606A322
	for <mptcp@lists.linux.dev>; Thu,  3 Dec 2026 14:32:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eZCWD2Ky
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C0211F0089A
	for <mptcp@lists.linux.dev>; Thu,  3 Dec 2026 14:32:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796308342;
	bh=Qrw0DD3+9z6TK8Mjyj+bl6ixeFXddhAQubwIQrrycsY=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=eZCWD2Ky1w7REjHMN3qpO0crW3V/Yf1AJZGLpJRxSJKz8zRnA2AhfNwzN9QdOXLlQ
	 8qGhFb9R4Cy7fNxB0t+jGDR9i+1mAbkq6zIwXV87Av8LbutAQve2i9i9tN1CGYpefg
	 VPUguLbh1SifFhPcPJhU8KPR5QaIZ03IoLhfhXroijIT3R4aJFInFEuydocFp0ab3n
	 lKLBWXoOPqv36KaWhHWSrE4gFvDFktFLguenXHu/uUya9nIwHbKYJIfk2MkZyn9s7z
	 KnOaXNtNgJGE4wlXUsqeDoouXLRH/8nScbPASOCT3TRlAcVQ22yaMi1dBSeLlIDebR
	 WlIhrzKeq+hdA==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v11 2/4] selftests: mptcp: sockopt: check app_limited
Date: Thu,  3 Dec 2026 22:32:12 +0800
Message-ID: <8ef897839c78600f163937f3c2d17bd5687c7ecb.1796308130.git.geliang@kernel.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796308130.git.geliang@kernel.org>
References: <cover.1796308130.git.geliang@kernel.org>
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

From: Geliang Tang <tanggeliang@kylinos.cn>

After a small data exchange, assert tcpi_delivery_rate_app_limited == 1
when expect_all_features() is enabled and tcpi_delivery_rate is non-zero.

rate_app_limited starts at 1 (tcp_init_sock) and is cleared only by
non-app-limited rate samples. The preceding commit evaluates MPTCP-level
conditions in mptcp_rate_check_app_limited(), stores the result in
msk->app_limited, and calls tcp_rate_check_app_limited() on each
scheduled subflow during push. This marks outgoing skbs as app-limited
so rate samples don't clear rate_app_limited.

The tcpi_delivery_rate guard skips the assertion when no rate sample
was measured yet, where rate_app_limited would trivially still be 1.

Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
---
 tools/testing/selftests/net/mptcp/mptcp_sockopt.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/tools/testing/selftests/net/mptcp/mptcp_sockopt.c b/tools/testing/selftests/net/mptcp/mptcp_sockopt.c
index b8158a1198eb..e57d47747fa5 100644
--- a/tools/testing/selftests/net/mptcp/mptcp_sockopt.c
+++ b/tools/testing/selftests/net/mptcp/mptcp_sockopt.c
@@ -635,6 +635,11 @@ static void connect_one_server(int fd, int pipefd)
 	do_getsockopts(&s, fd, total, total);
 
 	assert(s.mptcpi_rcv_delta == (uint64_t)total);
+
+	/* app-limited accounting only checked under EXPECT_ALL_FEATURES */
+	if (expect_all_features() && s.tcp_info.tcpi_delivery_rate)
+		assert(s.tcp_info.tcpi_delivery_rate_app_limited == 1);
+
 	close(fd);
 }
 
-- 
2.55.0

