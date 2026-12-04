Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420717;
	b=n+TTxJzc8U8wwLztpg0LqDfFQnur0E+vkBfO2vHyiQqS0dpcJKChSH+AF2sHHO9iJlsD
	 UHbfWBGC2VLKeXkPik8iR0NbkIIQ6TZVUZ3rWueDru6n9lQLGeW+bN0FAvc+RMh9tcoTX
	 bhjOTQLxMathtGewruBAyCwW5JYj78r4azFx5Y9eGMp0WQVPkvMKNjR+OKhXtSL4/zLw+
	 O+0oXH7TmfeoVd0x/k4a28YBc7v/m6+VvQlxYJgKXxUdRkvpZtDZJI+t9YJuaUlYJN8PI
	 Mu3yw65k5HjNY+CENemAS/fMHBDolGl150iKdYUUXST0oOG/8jHCx5vJWe3KMxEvtBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420717;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=EM8JExPzB0FJ0qQOqD7iH2koXJ0pyw/5UTC4Olaf5V0=;
	b=HzSuW08bNk5IgB9tWLI3W9AvD8AyimNp8zl7ZPpSygOIFZqhOBja4juSEvfL4Ky5PTF9
	 J8+qkWUFD4aqSj6pJ1UTFNeB94fc7wqAYG5rLJNENVH08fSftox0Z12JheAAujYqkvT2k
	 EQIsu1BnRv1YD8+3aVab3ZG3korv+PSNeNbyY/Yac25YNnHz6eJVYEACdhr4GeEGUSHUP
	 DuBnHPrOMC85CaKtBKxnZZjccs4xsSeFrvqll7yicH40xbi3OtI/V5tx0u6Lvin9RP6zj
	 dvmMtl3A5OAhio+bqHjNvQH14Ck0ULJy0VjicBek3VOHIH4d8EIJ5XawnQRffPyT70Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NaA9HCta;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 003E1606A336;
	Fri,  4 Dec 2026 21:45:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NaA9HCta
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C13A1F0093B;
	Fri,  4 Dec 2026 21:45:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796420716;
	bh=EM8JExPzB0FJ0qQOqD7iH2koXJ0pyw/5UTC4Olaf5V0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=NaA9HCtaNbBAPw7L+1XDxEjX/M/SdpW7cpdBevxZgaFHOLpdRn7Vq5K6vFzdOGQzA
	 aXpcvPftbxYn/UNzf+3NtfApFmSwh73egcaNiOKE2itD+GKM+/FQ5aQln9Xk6Pjb/6
	 rWu9z579jzbPMVHXD/hmCsK3jdX+9kgDJf2pGGy6iGkcX/BjUQp3QykNnaS9l4O3G9
	 SC328SVZbgc6eygEZ2R19fZcS+VvfopPLWlbBOO1vyerszq4DJ7C9vpE037sB/dU8r
	 6qv7wvsovH0UZYTkTbFRd4NTJ/AGLRsP0youjMHGUouxADtfh5AyHu4fWHhQHxCyMq
	 rpkXQEFf2CWcw==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Fri, 04 Dec 2026 22:44:38 +0100
Subject: [PATCH net-next 06/10] selftests: mptcp: join: dump stats with
 right title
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
Message-Id: <20261204-net-next-mptcp-misc-feat-7-5-v1-6-1449de51adae@kernel.org>
References: <20261204-net-next-mptcp-misc-feat-7-5-v1-0-1449de51adae@kernel.org>
In-Reply-To: <20261204-net-next-mptcp-misc-feat-7-5-v1-0-1449de51adae@kernel.org>
To: Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Yonglong Li <liyonglong@chinatelecom.cn>, Shuah Khan <shuah@kernel.org>, 
 Florian Westphal <fw@strlen.de>
Cc: netdev@vger.kernel.org, mptcp@lists.linux.dev, 
 linux-kselftest@vger.kernel.org, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1005; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=72jKp7LguuHWsB/2BiNKHLebynh42qt7IuWJUTn7E5Q=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLKFTYJjn3Vnx6/meZ+3iXfTvduZSn/2XZ68rIfnp2Cjx
 haeL6KFHaUsDGJcDLJiiizSbZH5M59X8ZZ4+VnAzGFlAhnCwMUpABNx4GL47/BY8ceteqtbDG1y
 K4XrU+pv9Ezh/NKsnc10/7ea/sMNbYwMK0U26Cjuy3wuXv762pHuY51zTM8qC0qsVzm0+HXDoxu
 T+AA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

This fixes a typo when dumping stats to print the right netns.

Indeed, the client netns was hardcoded instead of taking the netns given
in argument. Fixing that to avoid confusions when debugging issues.

Fixes: 658e53141780 ("selftests: mptcp: join: dump stats from history")
Reviewed-by: Geliang Tang <geliang@kernel.org>
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
 tools/testing/selftests/net/mptcp/mptcp_join.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/selftests/net/mptcp/mptcp_join.sh b/tools/testing/selftests/net/mptcp/mptcp_join.sh
index f4d8afaeda4f..c3ccce96b45b 100755
--- a/tools/testing/selftests/net/mptcp/mptcp_join.sh
+++ b/tools/testing/selftests/net/mptcp/mptcp_join.sh
@@ -1174,7 +1174,7 @@ _dump_stats()
 	local ns="${1}"
 	local side="${2}"
 
-	mptcp_lib_print_err "${side} ns stats (${ns2})"
+	mptcp_lib_print_err "${side} ns stats (${ns})"
 	mptcp_lib_pr_nstat "${ns}"
 	echo
 }

-- 
2.55.0

