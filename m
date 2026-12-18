Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616791;
	b=UO60y9SVUat5SQ9FwNv7s62lya4YeFu4rkhkIZitgCF+J8M6K7hyVtk8kjgxfzFFvwo6
	 9ahfho5OwK2Pj0i+gXvXxmvFr6sNykmdpoykmI5pttBiIAzVUWmxZKx2crIQhZUE0/ed6
	 6oyAgOPH+N/jUYYLQ+BiEWIF48CjJGNKm1bIUYUAItsPJSReFFfflOId8lzwkNf+4EuiZ
	 WfEAwawsRWgGlbmmQTXU7OH1Ow5KscL6gaJN/Rt1Anv6aqmMeITriDa7Tzd0kDJWJRWyo
	 ntb/kPczzLQVTYTC+YrlRaLsWGStzgAFrixePLvunN6o0EfJQqO2ULDAZrpT+7/5tWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616791;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=F5kbPGd05FvRQAQwRadyn8V2ICKxZp8b/CbBGaIURlg=;
	b=1YBi5hgG1+aXW1IIoP5asO5hEkgxeNZVmYZKfoz2aYVduOzpr/coWXouNmDz2sUZ99ar
	 elOgNo/wF4L5HLbeHq9idp63JCHbKqGHclB1woHHW1Q50Fn5/9n8v4UFDXKpY0fldP+Uq
	 1Ld1oNYAJei3j9bZp9qo/g5vuvru6c2Dmimjuia27bdKMzrj6ckRY6c7kzdinilz+OLMH
	 0rCteBjG1ONA1Vh+ijSW5Ml/+7/rJJyVC+AftSqUSJlpvOznn1/88RKruhGtLHEDfyEH8
	 hDTARaEnlIOehDr8gfBV8n4Wok/nEnx8aCf1SOZS9AktXIgmyhY4J96LrlxSKFPtLtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P10QHQhm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1935606A33E
	for <mptcp@lists.linux.dev>; Fri, 18 Dec 2026 17:59:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P10QHQhm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3410E1F000E8;
	Fri, 18 Dec 2026 17:59:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797616790;
	bh=F5kbPGd05FvRQAQwRadyn8V2ICKxZp8b/CbBGaIURlg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=P10QHQhmIJu1+aB8Qf3AWwq0cL085+fyD2Mxe/7Woevi6VEcyFeU9oM4qC4g5u9nC
	 EX9bQ1nzo/OU4fF21HSTb0DRx38Zg0WfU2PC+02Inx9w0y8foZ1os37Oi/FTJUInb9
	 VFMoG/Cz/hm+MAgl0eqCOElU+axWN7erkjpM+MvKR3secONX49HvaIKL4pEymSNbdu
	 706QutQC7ciFmNCY8eauD1SmPGzNHT6ok2iNzKqAl5VggSGzoy+t22PMcRrtwj3FNb
	 TU9tsQo7XmwR95i6yx0MgukwWqPeR1bZaP40IAMQTRxsY0zySX8l+irm0dtCn1T2Xv
	 w0w+XN/AmBOLA==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Fri, 18 Dec 2026 18:58:28 +0100
Subject: [PATCH mptcp-next mptcp-net v6 15/15] selftests: mptcp: userspace:
 clear local address entries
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
Message-Id: <20261218-mptcp-pm-userspace-id0-case-v6-15-97023dab5c3e@kernel.org>
References: <20261218-mptcp-pm-userspace-id0-case-v6-0-97023dab5c3e@kernel.org>
In-Reply-To: <20261218-mptcp-pm-userspace-id0-case-v6-0-97023dab5c3e@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Geliang Tang <geliang@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=4191; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=hyDG1wTVOLSPKwxKseCfYYiOt49rZkiCLBHBOK0jg+I=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJVS9oEmD9P3He69V3I3NTFf08/DN4YuSy3VXYbY23yk
 UtqDU8ndZSyMIhxMciKKbJIt0Xmz3xexVvi5WcBM4eVCWQIAxenAExk4QxGhn7hH+k1dmtLYxc6
 7c6SW+Re+TPZnifqXrfsy8eHU3Ie+TIyzDyRoW7dfC+B6avz5tl/nCee8Mr6MEfUS3AvSz0jz7u
 bDAA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

From: Geliang Tang <tanggeliang@kylinos.cn>

Now that the address entries are only removed from the local address
list when a REMOVE_ADDR is sent by the userspace PM, they are no longer
removed when a subflow is deleted.

To make the userspace PM selftests pass, explicitly remove the ID 23
used by each subflow subtest, on the side creating this subflow: without
that, the next subtests cannot use the same address with another ID.
Only the local address entry is cleared here: no RM_ADDR is sent,
because this address is not announced, and its subflow has already been
destroyed.

Reviewed-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
v5: new, Geliang's patch from
    https://patch.msgid.link/14518c91935dd1dab033fc9a86d3f7ebfacfbe09.1782513313.git.tanggeliang@kylinos.cn
    commit message reworded.
v6: no RM_ADDR is sent: comments and commit message reworded, incl. the
    title. (Clashiko)
---
 tools/testing/selftests/net/mptcp/userspace_pm.sh | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/tools/testing/selftests/net/mptcp/userspace_pm.sh b/tools/testing/selftests/net/mptcp/userspace_pm.sh
index 30a809752d1b..8ba35f8a02f0 100755
--- a/tools/testing/selftests/net/mptcp/userspace_pm.sh
+++ b/tools/testing/selftests/net/mptcp/userspace_pm.sh
@@ -603,6 +603,8 @@ test_subflows()
 	verify_subflow_events "$server_evts" "$SUB_CLOSED" "$server4_token" "$AF_INET" "10.0.2.1"\
 			      "10.0.2.2" "$client4_port" "23" "$client_addr_id" "ns1" "ns2"
 
+	# Clear the local address entry: not announced, no RM_ADDR sent
+	ip netns exec "$ns1" ./pm_nl_ctl rem id 23 token "$server4_token"
 	# RM_ADDR from client to server machine
 	ip netns exec "$ns2" ./pm_nl_ctl rem id $client_addr_id token\
 	   "$client4_token"
@@ -642,6 +644,8 @@ test_subflows()
 			      "dead:beef:2::1" "dead:beef:2::2" "$client6_port" "23"\
 			      "$client_addr_id" "ns1" "ns2"
 
+	# Clear the local address entry: not announced, no RM_ADDR sent
+	ip netns exec "$ns1" ./pm_nl_ctl rem id 23 token "$server6_token"
 	# RM_ADDR from client to server machine
 	ip netns exec "$ns2" ./pm_nl_ctl rem id $client_addr_id token\
 	   "$client6_token"
@@ -680,6 +684,8 @@ test_subflows()
 	verify_subflow_events "$server_evts" "$SUB_CLOSED" "$server4_token" "$AF_INET" "10.0.2.1"\
 			      "10.0.2.2" "$new4_port" "23" "$client_addr_id" "ns1" "ns2"
 
+	# Clear the local address entry: not announced, no RM_ADDR sent
+	ip netns exec "$ns1" ./pm_nl_ctl rem id 23 token "$server4_token"
 	# RM_ADDR from client to server machine
 	ip netns exec "$ns2" ./pm_nl_ctl rem id $client_addr_id token\
 	   "$client4_token"
@@ -721,6 +727,8 @@ test_subflows()
 	# RM_ADDR from server to client machine
 	ip netns exec "$ns1" ./pm_nl_ctl rem id $server_addr_id token\
 	   "$server4_token"
+	# Clear the local address entry: not announced, no RM_ADDR sent
+	ip netns exec "$ns2" ./pm_nl_ctl rem id 23 token "$client4_token"
 	sleep 0.5
 
 	# Attempt to add a listener at dead:beef:2::1:<subflow-port>
@@ -760,6 +768,8 @@ test_subflows()
 	# RM_ADDR6 from server to client machine
 	ip netns exec "$ns1" ./pm_nl_ctl rem id $server_addr_id token\
 	   "$server6_token"
+	# Clear the local address entry: not announced, no RM_ADDR sent
+	ip netns exec "$ns2" ./pm_nl_ctl rem id 23 token "$client6_token"
 	sleep 0.5
 
 	# Attempt to add a listener at 10.0.2.1:<new-port>
@@ -797,6 +807,8 @@ test_subflows()
 	# RM_ADDR from server to client machine
 	ip netns exec "$ns1" ./pm_nl_ctl rem id $server_addr_id token\
 	   "$server4_token"
+	# Clear the local address entry: not announced, no RM_ADDR sent
+	ip netns exec "$ns2" ./pm_nl_ctl rem id 23 token "$client4_token"
 }
 
 test_subflows_v4_v6_mix()
@@ -844,6 +856,8 @@ test_subflows_v4_v6_mix()
 	# RM_ADDR from server to client machine
 	ip netns exec "$ns1" ./pm_nl_ctl rem id $server_addr_id token\
 	   "$server6_token"
+	# Clear the local address entry: not announced, no RM_ADDR sent
+	ip netns exec "$ns2" ./pm_nl_ctl rem id 23 token "$client6_token"
 	sleep 0.5
 }
 

-- 
2.55.0

