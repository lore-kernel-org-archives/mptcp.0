Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721316;
	b=0vISJTogD502xXukOHT9rO3xELTmY1+DHzCRHE/dyceqMWnunN9803gPDQ+g0mu8eyjg
	 7NSVe5OWqIGCoye7DWFISYCjWLGd1nIFOqgAAFZZM0AkkqnK/VyAXpnNoEh5CXEd8w7yt
	 MuaE2C9DqV1ahgK2LYfDzZiizDqbolYYnEcI8zZYlWfNWlbiccP7buugEXP4npQuQwqtd
	 ikb24HDFEH4wcluta/HFjxikzhIBPaoDcpmaKquXwwnM8bBZcY6xfkOpZujBTegRt8AjQ
	 sHp3Zxh9TUqATLZ8KVDtXOK9L5P9bbxvWjSebxRvMlOjFaSMdvkNWBPm3rR/lBGUHMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721316;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=i3JXrXYMKNfadRjhDCc937GurCYlZNmmfmQnId8c5Rk=;
	b=BuojYCpb/3IgKfsPr7Xi0yokXd4PSd5YSgH7F0cwTbK/sPhdK+ZZqzOmsrVxhnIAJDFD
	 IN2PAbtWr9h7yTTaIUEiHTSBVLO5pbJ2gaHsUkeofmealGXo4+lbKc0Qgu6FQjHrfK/N2
	 Qb5ir3JXaXxMXb6XS9DExRmnUvX94GWYmI/vlGTpem9Vwoza94VJxJgWGR/qr3E7qL3f0
	 tE5pk8A7RkVBKOISvb2mbPAt3yA7pxRy0FN3eXb9zCDFCcpyyzpJWbvqaTpOSl967rYQU
	 OZnU5CD8qH9G6D/fWxWm9/YqRfRwHZUkl/Mdd+ycKN+YesX2yb5nCschUay5naIdu/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="DcgWT5/T";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22153606A32F
	for <mptcp@lists.linux.dev>; Tue,  8 Dec 2026 09:15:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DcgWT5/T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04ABE1F0092B
	for <mptcp@lists.linux.dev>; Tue,  8 Dec 2026 09:15:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796721316;
	bh=i3JXrXYMKNfadRjhDCc937GurCYlZNmmfmQnId8c5Rk=;
	h=From:To:Subject:Date;
	b=DcgWT5/TBHFvlawlUw5t1qkMIfH72/t8txK5wh9mDzUcwKosnSBj+C9mfyWbvC4Wn
	 BxtCRvf8b5wuMpF/H4uqHvRUP3GCuS8e1AOFm7FehgPx4S1MVqcRucFvY0+5TaslXQ
	 WUMRaFIQ+FifC7Vfdg020JcHERazLQW7dlkiWd7tRiKFEHLaBIaIqKuuF5Taq7gQnV
	 eAsIlmqb9VG0vR0entG9nYn3uiaQq34HDYdBN66IM2jLl4CXWoAKj7qGZoLz3gs4o9
	 J4q/lNr2Nm+hhvlS3MQs9gPqpw4TZNxz4/aqDK9G9ICNG6Hcsgu9KEXIusgx/y/Acq
	 DyOOCWWhfXrqg==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next 0/4] Fixes for DATA_FIN
Date: Tue,  8 Dec 2026 17:15:08 +0800
Message-ID: <cover.1796720923.git.tanggeliang@kylinos.cn>
X-Mailer: git-send-email 2.55.0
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

Put the fixes related to DATA_FIN together.

Gang Yan (1):
  mptcp: update mptcp_check_readable

Geliang Tang (3):
  mptcp: count the DATA_FIN in mptcp_inq_hint
  mptcp: drop skbs beyond the DATA_FIN
  mptcp: fix out-of-window DSN check

 net/mptcp/mib.c      |  1 +
 net/mptcp/mib.h      |  1 +
 net/mptcp/protocol.c | 92 +++++++++++++++++++++++++++++++++-----------
 3 files changed, 72 insertions(+), 22 deletions(-)

-- 
2.55.0

