Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611272;
	b=nSWc6PH3jxNH2zFLd50qzhk7i+Apv4M/aqaVED2z50hET2JvNdbYCyWVqcw1xtTckRS4
	 5nbV1igl5KEPHEFxgKH7aKtxuOUC8/OCBtBg1qsrZ6bPO0UNUmM2YD3oau7XP+RosQtAC
	 Fo4H1YdmIEk4DwxCo37Fg7iF/L4LvOZJ4B4MtAIuXY+aq9ZWrG9r9r7SP7LbcxZ+O/YDm
	 aLPpAMwGyIBsbMnr1UUC7bJyz2VefQvGcNbmL+7r0WpfRa3YShyqwhWpYGDeluQJ5pAxp
	 GixeiQ/LBT26Vo1mvtOJaSPZhvck7iOyroFgcs4rQggo0oULU4NANLBrefB3QaY5hJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=ofQWH18QHgca0G+pDQ7PiEctVg0m6kgtyuh22uq5ww0=;
	b=LzZpTgg5lBLZsqXZ3rjGL/oLPLhx6PX1rVHEtt/aWfCuHr2CrrkWPsIOeS/jhaXTo6qi
	 6hNB/s6U9VAAq0UbSXNxa5E4G2or5BAaU9wE2Jv+wcbROtuzlp7rceVRM3volTklba9XE
	 BxXBuHSbh0mLcHLW6bGTdlQ1ujE0bTz9sk3mOEe1+2vEy7JbBS0GHUZG2OKoDEa6GAHhl
	 5TldXRRMWVwQDp3QAOk57D7tS8HZrIXUAYTMI93yxnoQTbFoyaF8YF4SYuHQAnR7Bq3r0
	 PHELX9uw/HfHdUcn2SFpwNpqR9UZGWhg/Xk7zIWvm8fQ98/pno0kEN4G+ebxc6q2xyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E2neiSFG;
	arc=none smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AC5E606A682
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 06:14:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AC5E606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E2neiSFG
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-924848d319bso63310916d6.3
        for <mptcp@lists.linux.dev>; Tue, 29 Dec 2026 22:14:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798611271; x=1799216071; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ofQWH18QHgca0G+pDQ7PiEctVg0m6kgtyuh22uq5ww0=;
        b=E2neiSFGyqlFj2jomXlR9EuG5J+vgWX/XIFK1USX8F6NGq4mWD4uDLdBNIcUN/F+dH
         NOtrBC2HZYYrjV7VDFZUm95onN7PAx1MBaR9RrQf3OISLomZCQaMyOKE+8yY47Af+8m7
         ZXwuE5mz4YqwkZpjuK4fTcPzfxqBohi+L5WdNlLQ+X1mV9E11g//W9jBN8LjcIy2bsDP
         mCXLwQ6D/BWdDe6RwOPJApy+PKxdly5mmyIcO1oZ1YUrbrIhvY50MkOWS7GbWbpdlaqW
         op3Q0Vb45Uq+2CC8+8i3A430wNurqAnNXuUTWRssoHqjHivpKoDq+I2ln1F/uuI3oYKn
         taVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798611271; x=1799216071;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ofQWH18QHgca0G+pDQ7PiEctVg0m6kgtyuh22uq5ww0=;
        b=JRVY2GGQ7SIyEqaZQ/UPD0F1/MfXk+4RyA7hjxWbA9MNkJOiIAH7P20GzNyxPgzA8J
         eSX57bge0m1J0KcHippHbCOVl2myq9EsOn9eyeAJHjwcw044xmD3sNEQtR9QBBoqi54P
         NVmcbJTmGpoc9PDdnXPlB3J2G2j7xQl2ZYRW60QGrz29Uldvjj0IAmB9Vyxa4bvufLBv
         jJBS9y6CgmSV1sNzq7jp4pHH3UIsMQos098ClYISJ/DbsONFhhCsTHQSjCwH0kZMrULJ
         tsiuza8pQv2C3i79nAVWz/9hCYNv7yvYUZGET2RI2weDnKU5BMbe3Fs2OsXe/mEM8v3a
         +dqw==
X-Gm-Message-State: AB4q+uEIlq+k8WnmkpQDqoGzGDyrWBwZUKUBE3zCYPytvcYjRUaAXO1I
	0VR2hU8KUpkuXzJU7EiamULk1G4E2xPsxMpSflHByW8L83j16mQ085E=
X-Gm-Gg: AZFdTZce+7hC2yWyIzYzlF/X0IlkCAZtMe+x89CXOpPugCzX32yupJvhAjHXSljmzVM
	MBybh/tDbI2BJ5JEEELyt+DQJFDA4DqZdCUr9MNrcifl6Jvj08KHssSP6hNJKUmEOGNHXgFbjhd
	5cBhUlqSrXEno064tFsOnIUKkssb15lqctysaL8DZ343sR/U6xi+ATS8wIh0/KlWydB7GexlEUe
	h56vG+tLJ5B+zySYUulSmET3RUoN1CXwZ0OIVsnfokZLVwfte/2d64woFrSKJatxZKr4Jfv9woQ
	uiqIcZHVqeuieoy/LTMgacwLW9hvSEX25rizuKps9I7WerimlKwyfgETc2TUGE7g+Q44h4RczNJ
	vEiWNLo25yH1UL3SR0yF9H63rNRJ7l+07kuAQPYSDYr25a8D/b346r7dH4L/mL62xHdtMB29nFI
	ekvE9nTT+8rH45qSzYTLuo66+YHBfawrbtBNxC7ZEsKBi0hswm2Cao+YjO6Yrv4r4pBwRnahjTm
	iSJUch2J7G5AQ6Ajak03nZNubOpNVyXJuRPHeQyLMqrr3UYPEllin4K2iJd4efWCrC6O4VMZiVS
	ogruJbnKwpdytgxYn6VzZKzeXeDVC6wFvLBkya3U9gdAVrbfscgG/yfxOlb0xuUo
X-Received: by 2002:ad4:5f0c:0:b0:926:55a2:b9ce with SMTP id 6a1803df08f44-92655a2bb0amr387277536d6.45.1798611271220;
        Tue, 29 Dec 2026 22:14:31 -0800 (PST)
Received: from github.com ([74.235.103.134])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9264d17a024sm200439236d6.34.2026.12.29.22.14.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:14:30 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: Lin Lei <llleigoing@gmail.com>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To: <20261230044731.453042-1-llleigoing@gmail.com>
References: <20261230044731.453042-1-llleigoing@gmail.com>
Subject: Re: [PATCH mptcp-next v2] mptcp: use the MPTCP estimate for
 subflow rcvbuf growth
Message-ID: <f11301c9-0b11-dec5-ed20-d384ab754386@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Wed, 30 Dec 2026 06:14:30 +0000
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8

Hi Lin,

Thank you for your modifications, that's great!

Our CI did some validations and here is its report:

- KVM Validation: normal (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: normal (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: btf-normal (only bpftest_all): Success! =E2=9C=85
- KVM Validation: btf-debug (only bpftest_all): Success! =E2=9C=85
- Perf: Unstable: regression:sched-baseline regression:sched-bbr =
regression:sched-dc regression:sched-rmem(4) regression:sched-serverlim =
validation:sched-loss =E2=9A=A0=EF=B8=8F  (1 improvements, 83 new outliers =
to review)
- Task: https://github.com/multipath-tcp/mptcp_net-next/actions/=
runs/52684191740

Initiator: Patchew Applier
Commits: https://github.=
com/multipath-tcp/mptcp_net-next/commits/f15f4a7a8c38
Patchwork: https://patchwork.kernel.org/project/mptcp/list/?=
series=3D1256655


If there are some issues, you can reproduce them using =
the same environment as
the one used by the CI thanks to a docker image, e.=
g.:

    $ cd [kernel source code]
    $ docker run -v "${PWD}:${PWD}:rw" =
-w "${PWD}" --privileged --rm -it \
        --pull always =
mptcp/mptcp-upstream-virtme-docker:latest \
        auto-normal

For more details:

    https://github.com/multipath-tcp/mptcp-upstream-virt=
me-docker


Please note that despite all the efforts that have been already=
 done to have a
stable tests suite when executed on a public CI like here, =
it is possible some
reported issues are not due to your modifications. =
Still, do not hesitate to
help us improve that ;-)

Cheers,
MPTCP GH Action bot
Bot operated by Matthieu Baerts (NGI0 =
Core)
