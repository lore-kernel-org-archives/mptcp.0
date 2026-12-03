Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269819;
	b=o+1ftXeFG6Eomu+LzSP/ycQ06W2bdSN/vsoFtOQ5uD4EpzGM0m/RYcYVgAuRvI4CXm3T
	 vo6VfLm9jotrwrhBvjKcUz95Z5euOZgyvNv2f8kc66vs7D6OZ3Hkkhz6Vk/+3QLqxaXcV
	 NP4hmV0JfeKU0gd7dZ51rM55qtnxkYaG0nLqvPah1HWJDqOPvXdm4B7L2S+obwVPh7+zY
	 eWw35s+BmTPJQrQl0IexxLXUPz2Oa4e74N3mtaEMJ4VWX6qCTkjAySB2kmgZtONE5t1jR
	 GLpteb440cRj8uaW1bmG3VBxMRYxeyEeeKyoVXoCuxtoFeedNsvssReiWqSfJ5M+E6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269819;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=e7/AQvbL0RB5QKtUrdWiQzH1NQ+LHuY6EI74x4sNEwk=;
	b=lniRE/qSkTEZOT3zMhrBep0U4YPGBGqiifsxFCE/VKM8sbsSOHjqtp7OdNZ4xU5tWXXT
	 ej+1ePxGBZFPLdF7lc7tAOUAE6lV6ARinQeIIf7e61W/GOlBmg3/7qMIcDwqdgXryz2hH
	 glUHz8v+92SO83EakM999OE0PA43ACj2Xlo6sAJwRFwM1KfX70D1xcITmFzAJzsumzBUg
	 INYhLii+qdFMx7N+Iru79ioW+xIg/XJvEmtetgqPsvB369jc6YCazY61Fz6OMPsE3hfYG
	 jDs4JEW4niSlkjhYtbTe0zBCOzR0obsSkz7lRILXGsEtRHYJ8LxHDqIadyTtbi+PmdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ifL26spY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A3F5606A335
	for <mptcp@lists.linux.dev>; Thu,  3 Dec 2026 03:50:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ifL26spY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA4391F00896
	for <mptcp@lists.linux.dev>; Thu,  3 Dec 2026 03:50:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796269819;
	bh=e7/AQvbL0RB5QKtUrdWiQzH1NQ+LHuY6EI74x4sNEwk=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=ifL26spY/YKwsHiodsUPB/HwzuteGhmySty8JbiedFtkApc00kK6y9SfyXLX2Zh0Q
	 u0vSKHwt+JIxItaiXb5F8vsdjnWgd116aps1thARgwarT2xnHIgIto8q86m30ySHyM
	 NYBvQoOBTSLErL8B00+zK5sP3Jxmy5xI13ah3Ccai75OEFz9V/g+kXat8KlcQ1Jqni
	 /REmDS09HxJE6NlIijaS7pWrRJrv4H4VHhyCMUl+V+jg2uLA4020YDMQuRoeVLDH0+
	 m7eiQjLeNPPrEqeFG3fLbFkHe+GBxUHkaUBgBUkbQH5uel3B3OoovNt+taDE/QqeBc
	 KX5oI5EBFTp9g==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v9 2/4] selftests: mptcp: sockopt: check app_limited
Date: Thu,  3 Dec 2026 11:50:09 +0800
Message-ID: <96b3f89c5f46405320969a235a5dd58780da7d70.1796269554.git.tanggeliang@kylinos.cn>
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

From: Geliang Tang <tanggeliang@kylinos.cn>

After a small data exchange, assert tcpi_delivery_rate_app_limited == 1
and tcpi_delivery_rate > 0 when expect_all_features() is enabled.

rate_app_limited starts at 1 (tcp_init_sock) and is cleared only by
non-app-limited rate samples. The preceding commit evaluates MPTCP-level
conditions in mptcp_rate_check_app_limited(), stores the result in
msk->app_limited, and calls tcp_rate_check_app_limited() on each
scheduled subflow during push. This marks outgoing skbs as app-limited
so rate samples don't clear rate_app_limited.

The tcpi_delivery_rate > 0 check confirms a rate sample was actually
measured, not just the initial value of 1.

Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
---
 tools/testing/selftests/net/mptcp/mptcp_sockopt.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/tools/testing/selftests/net/mptcp/mptcp_sockopt.c b/tools/testing/selftests/net/mptcp/mptcp_sockopt.c
index b8158a1198eb..f5605c7f3b99 100644
--- a/tools/testing/selftests/net/mptcp/mptcp_sockopt.c
+++ b/tools/testing/selftests/net/mptcp/mptcp_sockopt.c
@@ -635,6 +635,13 @@ static void connect_one_server(int fd, int pipefd)
 	do_getsockopts(&s, fd, total, total);
 
 	assert(s.mptcpi_rcv_delta == (uint64_t)total);
+
+	/* app-limited accounting only checked under EXPECT_ALL_FEATURES */
+	if (expect_all_features()) {
+		assert(s.tcp_info.tcpi_delivery_rate_app_limited == 1);
+		assert(s.tcp_info.tcpi_delivery_rate > 0);
+	}
+
 	close(fd);
 }
 
-- 
2.55.0

