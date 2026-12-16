Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421208;
	b=1PccDkQaniYGBrvELlAaKYAW22OIqQGLwfl+VATTd7ZMRaFQEy941ev42BNPdTTxiQbE
	 Iq2/PDkIhGJQrqGrrU8EVoHHatVc3qk5gsZUu12vmkDgbZIyJZDgkq4JCEqvFFzG/hSM6
	 6XtJxMZm4GZB0ZxxwM5rGU3xGRrqwed9TwA3GCvlN9lWFWjzY2yvttpHK0swO1x5GwK9Q
	 Jw6UbKN1zqmFxMrc+lDL8TBl9Z7GYisDSADdR1ZgbtfZcXMcqhLqsWKFR02oWFbnX6yGh
	 EJzL5bRNgXKHz7W47G6xQZum2KlZx+eey4AwyQvpZKfp1jT6iw22JJ3HkilCdXUQ+mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421208;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=WD7gFIyPLWiek9QeFU/EqlGwsBkBmd+uVbVvj8HywKw=;
	b=kQa3SlqvJbOcTe8abs85jqE+nAiuUSs/GhfoIwFqJCgXpBOoUQJaa1h0bQpch7EkOJke
	 Je1UqHbWy1vZOZ59AjTWA7XdunFPPXCzMOg//4dXEACKbuujX57lTogr/Wkvo2EjgXKnV
	 MQ8GQ6Oxxf+Z85YgI2w7CAEPTJ1MBuZ+QLD3uBKbpj/6g4oCKXHwoY+ECi+hs4W0QqDQX
	 +cDMfSOqvxjfHQol/o5YTBCQcBNE1/yQ8IpO7tBJYxYy+u4bO7N+lUYPHngI6hbyWOdTu
	 XJoccsNllsu1PcKkgFgp5EL8T1cE7Xswj+GsmmVGGPPvOIWUKa/kSodb2P6862Bi10g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a5+7+Nvl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78CB6606A320
	for <mptcp@lists.linux.dev>; Wed, 16 Dec 2026 11:40:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a5+7+Nvl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCF1F1F01566;
	Wed, 16 Dec 2026 11:40:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797421208;
	bh=WD7gFIyPLWiek9QeFU/EqlGwsBkBmd+uVbVvj8HywKw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=a5+7+NvlNXENDLW4lE40yUMMq/zPcGfogpGmKDVN/o7LkPZOC5I0IqXXg30kpO8IX
	 W8dp9zVfHV7mfcHG2utMP88o5w8Ej4oerwat2YLPPl5IfaI9c6zgPzM3CT5za553uE
	 bHTlESp192mFAvHSDrd2Faj758Ad12zdtRXmA9vHBIvNRd8nUE1UVUefDSOFd0fyeq
	 ATyCYmNugOHr2Lt5ZfENhMTI+c/vzRiLh9l/VWRLdzioIIZHm9MTc+60WRXb857vHG
	 oKeTNGbLzJ1Q2ejjiTSsPJ45R4jbxB4L1WaG7UJdMUB5MX/JOqC1KqRPbpLef3Nrvf
	 gKcsU+dKnrGuw==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 16 Dec 2026 12:39:50 +0100
Subject: [PATCH mptcp-next mptcp-net v5 12/12] selftests: mptcp: userspace:
 send RM_ADDR between server and client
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
Message-Id: <20261216-mptcp-pm-userspace-id0-case-v5-12-df1a58dd66f9@kernel.org>
References: <20261216-mptcp-pm-userspace-id0-case-v5-0-df1a58dd66f9@kernel.org>
In-Reply-To: <20261216-mptcp-pm-userspace-id0-case-v5-0-df1a58dd66f9@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Geliang Tang <geliang@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3934; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=UUrukywAYfQ7ESQYxbChKFP3eUw7YieS78IRZ73IdEo=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLKVKno4QjSX9c5Yy71YPWGWTIrgNL/7i4/1bn/HdW2Pr
 cuBY1xHOkpZGMS4GGTFFFmk2yLzZz6v4i3x8rOAmcPKBDKEgYtTACaiF8TI8PbtLeN/bu41e5+F
 31nU6Nq10mX9AweN6Annau5U7ysPlmZk+OW0uOpKktg3pv6YhC8XaiYzH60WWSa7carTjIi3t8J
 mcgMA
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

From: Geliang Tang <tanggeliang@kylinos.cn>

Now that the address entries are only removed from the local address
list when a REMOVE_ADDR is sent by the userspace PM, they are no longer
removed when a subflow is deleted.

To make the userspace PM selftests pass, explicitly send RM_ADDR after
each subflow subtest in test_subflows(): remove the local ID 23 on the
server side, and the corresponding address IDs on the client side. Also
remove the ID 23 on the client side in test_subflows_v4_v6_mix(). This
properly clears the address entries, and avoids interferences between
the tests.

Reviewed-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
v5: new, Geliang's patch from
    https://patch.msgid.link/14518c91935dd1dab033fc9a86d3f7ebfacfbe09.1782513313.git.tanggeliang@kylinos.cn
    commit message reworded.
---
 tools/testing/selftests/net/mptcp/userspace_pm.sh | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/tools/testing/selftests/net/mptcp/userspace_pm.sh b/tools/testing/selftests/net/mptcp/userspace_pm.sh
index 30a809752d1b..4b4b3d5283fa 100755
--- a/tools/testing/selftests/net/mptcp/userspace_pm.sh
+++ b/tools/testing/selftests/net/mptcp/userspace_pm.sh
@@ -603,6 +603,8 @@ test_subflows()
 	verify_subflow_events "$server_evts" "$SUB_CLOSED" "$server4_token" "$AF_INET" "10.0.2.1"\
 			      "10.0.2.2" "$client4_port" "23" "$client_addr_id" "ns1" "ns2"
 
+	# RM_ADDR from server to client machine
+	ip netns exec "$ns1" ./pm_nl_ctl rem id 23 token "$server4_token"
 	# RM_ADDR from client to server machine
 	ip netns exec "$ns2" ./pm_nl_ctl rem id $client_addr_id token\
 	   "$client4_token"
@@ -642,6 +644,8 @@ test_subflows()
 			      "dead:beef:2::1" "dead:beef:2::2" "$client6_port" "23"\
 			      "$client_addr_id" "ns1" "ns2"
 
+	# RM_ADDR from server to client machine
+	ip netns exec "$ns1" ./pm_nl_ctl rem id 23 token "$server6_token"
 	# RM_ADDR from client to server machine
 	ip netns exec "$ns2" ./pm_nl_ctl rem id $client_addr_id token\
 	   "$client6_token"
@@ -680,6 +684,8 @@ test_subflows()
 	verify_subflow_events "$server_evts" "$SUB_CLOSED" "$server4_token" "$AF_INET" "10.0.2.1"\
 			      "10.0.2.2" "$new4_port" "23" "$client_addr_id" "ns1" "ns2"
 
+	# RM_ADDR from server to client machine
+	ip netns exec "$ns1" ./pm_nl_ctl rem id 23 token "$server4_token"
 	# RM_ADDR from client to server machine
 	ip netns exec "$ns2" ./pm_nl_ctl rem id $client_addr_id token\
 	   "$client4_token"
@@ -721,6 +727,8 @@ test_subflows()
 	# RM_ADDR from server to client machine
 	ip netns exec "$ns1" ./pm_nl_ctl rem id $server_addr_id token\
 	   "$server4_token"
+	# RM_ADDR from client to server machine
+	ip netns exec "$ns2" ./pm_nl_ctl rem id 23 token "$client4_token"
 	sleep 0.5
 
 	# Attempt to add a listener at dead:beef:2::1:<subflow-port>
@@ -760,6 +768,8 @@ test_subflows()
 	# RM_ADDR6 from server to client machine
 	ip netns exec "$ns1" ./pm_nl_ctl rem id $server_addr_id token\
 	   "$server6_token"
+	# RM_ADDR6 from client to server machine
+	ip netns exec "$ns2" ./pm_nl_ctl rem id 23 token "$client6_token"
 	sleep 0.5
 
 	# Attempt to add a listener at 10.0.2.1:<new-port>
@@ -797,6 +807,8 @@ test_subflows()
 	# RM_ADDR from server to client machine
 	ip netns exec "$ns1" ./pm_nl_ctl rem id $server_addr_id token\
 	   "$server4_token"
+	# RM_ADDR from client to server machine
+	ip netns exec "$ns2" ./pm_nl_ctl rem id 23 token "$client4_token"
 }
 
 test_subflows_v4_v6_mix()
@@ -844,6 +856,8 @@ test_subflows_v4_v6_mix()
 	# RM_ADDR from server to client machine
 	ip netns exec "$ns1" ./pm_nl_ctl rem id $server_addr_id token\
 	   "$server6_token"
+	# RM_ADDR from client to server machine
+	ip netns exec "$ns2" ./pm_nl_ctl rem id 23 token "$client6_token"
 	sleep 0.5
 }
 

-- 
2.55.0

