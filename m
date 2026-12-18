Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616784;
	b=WakbTnlyHjiQEz660XDFlRwnnHMgPklwp7qRPxpXlJMTXAbKlGSuxCZxcN34j30OlX9l
	 o8AQoydntV5E1nLcydnGi82ZKfepXhHZdvQCTn1zv14/TVeaAa3nHO+wffovOaC7n/AxE
	 65xeE8shLYRRcIS+2JIsCDoP7UjhMX+mvTr3CzkmaNEpbcxuA/jm0RNO2alvcP1TkDWTf
	 fm5M3ZIKRdOjp0KqIIEASWU5ZPFwo+q+YO+bGdnrgoBQeZh0uO+Njy2cfl/ALYDUSELsg
	 cJoBS8z/CMpz0PHbXx/NAFJcc/s50mbWk6b6Snz3xftkUFC6rfC2WC/7TtfBo8wlt5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616784;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=GYr+tmuzA7Y7GH1jL/We9Y2YLd/9+WE8o5zuY9zHxCs=;
	b=vCjpn0Ks0JSyd2rPbXY0uQy1aLF+8bHsCjEB2139zV6JdFrpbJeMtuLtNopdQ+6nmiIR
	 uU5jX88+EhH7AaL7eYpZpishmr2XHNDTxWnVBpu3nwJLKJKkbkDT6e2yVzj4jcRBuQAaW
	 yOQtYgzqUcTgeQBnmvf1aKr51DO6ECAxv7xqDRt8TAOrifkLyrZlJhiJjhfsHs3d7pGU2
	 LTxEOeeBpSOHIV8OPgEINEII1yqXGDS2Bqxmu7sycb0xcgR6oMJV4wHfwqr5eyANkryPb
	 cz80L7z8endlhaOTZrVuZC/sPaxsl8nuFDqWS0QhTYxtsUs2/jybcbpPra+FXa6Mw0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GWZnGlh5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90461606A332
	for <mptcp@lists.linux.dev>; Fri, 18 Dec 2026 17:59:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GWZnGlh5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 065FB1F000DD;
	Fri, 18 Dec 2026 17:59:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797616784;
	bh=GYr+tmuzA7Y7GH1jL/We9Y2YLd/9+WE8o5zuY9zHxCs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=GWZnGlh5vz4nZmfLSFEPJJX4Z7U03ZpFbAZu+WlTwzsBh1Cq9T7HRNWlhEjXxq7mw
	 mdosEkynTGGBna5/spx7S714J6iVWzxw5izGKj38xQEX7J88xd1MN0c6nTfrTKz9yS
	 tldjarIp5fmGTHoVMtzlCyfG/3U8QmpGKs4QgSd7bXhdutYHkkdGv4suyKW3R/sco4
	 561uhwtxSY9nmYvfbDM+7Fb9p9bpbaf/8DQsrUvj+oAPd6PnCitrxDP7vsMvCPe+jk
	 8v4ACgPXeS2bAKbdw0UPXBiYASVR1XzHXFogPIY3tM7J9ca9FqSbGIPD/5mXRyn67l
	 BfzlJNT5zMlKA==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Fri, 18 Dec 2026 18:58:21 +0100
Subject: [PATCH mptcp-next mptcp-net v6 08/15] selftests: mptcp: join: fix
 userspace_pm_rm_addr helper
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
Message-Id: <20261218-mptcp-pm-userspace-id0-case-v6-8-97023dab5c3e@kernel.org>
References: <20261218-mptcp-pm-userspace-id0-case-v6-0-97023dab5c3e@kernel.org>
In-Reply-To: <20261218-mptcp-pm-userspace-id0-case-v6-0-97023dab5c3e@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1951; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=4pL5P9fsB69OdpR+4xd1OLmsCa874BuhBhJdpkKilc8=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJVS5q83gr5PdEKb35vx3C57X3N5LRzmXqP1J89+DjFt
 WLGqvVmHaUsDGJcDLJiiizSbZH5M59X8ZZ4+VnAzGFlAhnCwMUpABPh2MnIcH/1hkqVknUZbzR0
 GhxLHqps3qqnGFVatdPuzo5G/9BTSxkZvrHtSdG4kbV5W+ke7znMu7hOmF2f8TfBbzefbvqe5JP
 RzAA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

After having sent the RM_ADDR, this helper waits for the RmAddr counter
to be incremented, but on the sender side, while this counter is only
incremented on the receiver side. Each call then waits for the whole
timeout, more than one second, without checking that the RM_ADDR has
been received.

Instead, check the counter on the other side, as done in do_transfer().
The wrong side has been checked since the introduction of this wait,
which was simply skipped before commit 9168ea02b898 ("selftests: mptcp:
fix wait_rm_addr/sf parameters").

This issue has been found by an AI code review agent (Sashiko), while
reviewing a patch adding new calls of this helper.

Fixes: 4369c198e599 ("selftests: mptcp: test userspace pm out of transfer")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
No need to wait for the sender to remove its subflow: the next checks
are done ~100 ms later, no failure seen, even with a loaded host.
v5: new, for an issue found by Sashiko. For mptcp-next: not urgent.
---
 tools/testing/selftests/net/mptcp/mptcp_join.sh | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/net/mptcp/mptcp_join.sh b/tools/testing/selftests/net/mptcp/mptcp_join.sh
index 165265b628f7..938a899858f6 100755
--- a/tools/testing/selftests/net/mptcp/mptcp_join.sh
+++ b/tools/testing/selftests/net/mptcp/mptcp_join.sh
@@ -3870,15 +3870,19 @@ userspace_pm_add_addr()
 userspace_pm_rm_addr()
 {
 	local evts=$evts_ns1
+	local peer=$ns2
 	local tk
 	local cnt
 
-	[ "$1" == "$ns2" ] && evts=$evts_ns2
+	if [ "$1" == "$ns2" ]; then
+		evts=$evts_ns2
+		peer=$ns1
+	fi
 	tk=$(mptcp_lib_evts_get_info token "$evts")
 
-	cnt=$(rm_addr_count ${1})
+	cnt=$(rm_addr_count ${peer})
 	ip netns exec $1 ./pm_nl_ctl rem token $tk id $2
-	wait_rm_addr $1 "${cnt}"
+	wait_rm_addr ${peer} "${cnt}"
 }
 
 # $1: ns ; $2: addr ; $3: id

-- 
2.55.0

